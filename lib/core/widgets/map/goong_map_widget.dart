import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart' as geo;
import 'package:maplibre_gl/maplibre_gl.dart';
import 'package:carbooking/core/network/remote_config.dart';
import 'package:carbooking/core/constants/app_color.dart';

const double _kLongDistanceThresholdKm = 100.0;
const double _kMinZoom = 4.0;
const double _kMaxZoom = 18.0;

class GoongMapWidget extends StatefulWidget {
  const GoongMapWidget({
    super.key,
    this.initialCenter,
    this.initialZoom = 15.0,
    this.onCameraMove,
    this.onMapReady,
    this.markers = const [],
    this.location,
    this.showCenterMarker = false,
    this.centerMarkerIcon,
    this.isDragging = false,
  });

  final LatLng? initialCenter;
  final double initialZoom;
  final void Function(LatLng? center, double? zoom)? onCameraMove;
  final void Function(MaplibreMapController)? onMapReady;
  final List<GoongMarker> markers;
  final LatLng? location;
  final bool showCenterMarker;
  final IconData? centerMarkerIcon;
  final bool isDragging;

  @override
  State<GoongMapWidget> createState() => _GoongMapWidgetState();
}

class _GoongMapWidgetState extends State<GoongMapWidget> {
  MaplibreMapController? _mapController;
  bool _isMapReady = false;
  bool _isStyleLoaded = false;
  final List<Symbol> _symbols = [];
  Timer? _markerDebounceTimer;
  List<GoongMarker> _pendingMarkers = [];

  static const _defaultCenter = LatLng(21.0285, 105.8542);
  static const _markerDebounceMs = 300;
  LatLng? _lastKnownLocation;

  @override
  void dispose() {
    _markerDebounceTimer?.cancel();
    _symbols.clear();
    _mapController = null;
    super.dispose();
  }

  @override
  void didUpdateWidget(GoongMapWidget oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.location != null &&
        widget.location != oldWidget.location &&
        _isMapReady) {
      _moveToLocation(widget.location!);
    }

    if (!_listEquals(widget.markers, oldWidget.markers) && _isStyleLoaded) {
      _scheduleMarkerUpdate(widget.markers);
    }
  }

  bool _listEquals(List<GoongMarker> a, List<GoongMarker> b) {
    if (a.length != b.length) return false;
    for (int i = 0; i < a.length; i++) {
      if (a[i].position != b[i].position) return false;
    }
    return true;
  }

  void _scheduleMarkerUpdate(List<GoongMarker> markers) {
    _markerDebounceTimer?.cancel();
    _pendingMarkers = markers;
    _markerDebounceTimer = Timer(
      const Duration(milliseconds: _markerDebounceMs),
      () => _updateMarkers(_pendingMarkers),
    );
  }

  double _calculateDistanceKm(LatLng from, LatLng to) {
    const double earthRadiusKm = 6371.0;
    final dLat = _toRadians(to.latitude - from.latitude);
    final dLng = _toRadians(to.longitude - from.longitude);
    final a = math.sin(dLat / 2) * math.sin(dLat / 2) +
        math.cos(_toRadians(from.latitude)) *
            math.cos(_toRadians(to.latitude)) *
            math.sin(dLng / 2) *
            math.sin(dLng / 2);
    final c = 2 * math.atan2(math.sqrt(a), math.sqrt(1 - a));
    return earthRadiusKm * c;
  }

  double _toRadians(double degrees) => degrees * math.pi / 180;

  Future<void> _moveToLocation(LatLng location, {double zoom = 18}) async {
    if (!_isMapReady || _mapController == null || !mounted) return;

    try {
      final cameraUpdate = CameraUpdate.newLatLngZoom(location, zoom);

      if (_lastKnownLocation != null) {
        final distanceKm = _calculateDistanceKm(_lastKnownLocation!, location);

        if (distanceKm > _kLongDistanceThresholdKm) {
          await _mapController!.moveCamera(cameraUpdate);
          debugPrint('GoongMap: Long distance ($distanceKm km) - using moveCamera');
        } else {
          await _mapController!.animateCamera(cameraUpdate);
        }
      } else {
        await _mapController!.moveCamera(cameraUpdate);
      }

      _lastKnownLocation = location;
    } catch (e) {
      debugPrint('GoongMap move failed: $e');
    }
  }

  Future<void> smartMoveToLocation(
    LatLng location, {
    double zoom = 16,
    bool forceAnimate = false,
  }) async {
    if (!_isMapReady || _mapController == null || !mounted) return;

    try {
      final cameraUpdate = CameraUpdate.newLatLngZoom(location, zoom);

      if (forceAnimate) {
        await _mapController!.animateCamera(cameraUpdate);
      } else if (_lastKnownLocation != null) {
        final distanceKm = _calculateDistanceKm(_lastKnownLocation!, location);
        if (distanceKm > _kLongDistanceThresholdKm) {
          await _mapController!.moveCamera(cameraUpdate);
        } else {
          await _mapController!.animateCamera(cameraUpdate);
        }
      } else {
        await _mapController!.moveCamera(cameraUpdate);
      }

      _lastKnownLocation = location;
    } catch (e) {
      debugPrint('GoongMap smartMove failed: $e');
    }
  }

  Future<void> _updateMarkers(List<GoongMarker> markers) async {
    if (_mapController == null || !mounted || !_isStyleLoaded) return;

    try {
      for (final symbol in List.from(_symbols)) {
        if (!mounted) return;
        await _mapController!.removeSymbol(symbol);
      }
      _symbols.clear();

      for (final marker in markers) {
        if (!mounted) return;
        final symbol = await _mapController!.addSymbol(
          SymbolOptions(
            geometry: marker.position,
            iconImage: marker.iconImage ?? 'marker-15',
            iconSize: marker.iconSize ?? 1.5,
            textField: marker.title,
            textOffset: const Offset(0, 2),
          ),
        );
        _symbols.add(symbol);
      }
    } catch (e) {
      debugPrint('GoongMap updateMarkers error: $e');
    }
  }

  void _onMapCreated(MaplibreMapController controller) {
    _mapController = controller;
    _isMapReady = true;
    widget.onMapReady?.call(controller);
  }

  void _onStyleLoaded() {
    if (!mounted) return;
    _isStyleLoaded = true;

    if (widget.markers.isNotEmpty) {
      _scheduleMarkerUpdate(widget.markers);
    }

    if (widget.location != null) {
      _moveToLocation(widget.location!);
    }
  }

  void _onCameraIdle() {
    if (_mapController == null || !mounted) return;
    final position = _mapController!.cameraPosition;
    widget.onCameraMove?.call(position?.target, position?.zoom);
  }

  @override
  Widget build(BuildContext context) {
    final center = widget.initialCenter ?? widget.location ?? _defaultCenter;

    return Stack(
      children: [
        MaplibreMap(
          styleString: RemoteConfig.goongStyleUrl,
          initialCameraPosition: CameraPosition(
            target: center,
            zoom: widget.initialZoom,
          ),
          onMapCreated: _onMapCreated,
          onStyleLoadedCallback: _onStyleLoaded,
          onCameraIdle: _onCameraIdle,
          myLocationEnabled: true,
          myLocationTrackingMode: MyLocationTrackingMode.None,
          compassEnabled: true,
          rotateGesturesEnabled: true,
          scrollGesturesEnabled: true,
          tiltGesturesEnabled: true,
          zoomGesturesEnabled: true,
          minMaxZoomPreference: const MinMaxZoomPreference(_kMinZoom, _kMaxZoom),
        ),
        Positioned(
          bottom: 145,
          right: 16,
          child: FloatingActionButton.small(
            heroTag: 'goongMyLocationBtn',
            backgroundColor: Colors.white,
            elevation: 4,
            onPressed: _handleMyLocationPressed,
            child: const Icon(
              Icons.my_location,
              color: Colors.blueAccent,
              size: 20,
            ),
          ),
        ),
        if (widget.location != null)
          Positioned(
            bottom: 200,
            right: 16,
            child: FloatingActionButton.small(
              heroTag: 'goongCenterBtn',
              backgroundColor: Colors.white,
              elevation: 4,
              onPressed: () => _moveToLocation(widget.location!),
              child: const Icon(
                Icons.center_focus_strong,
                color: Colors.blueAccent,
                size: 20,
              ),
            ),
          ),
        if (widget.showCenterMarker)
          Center(
            child: GrabStyleMarker(
              icon: widget.centerMarkerIcon,
              isDragging: widget.isDragging,
            ),
          ),
      ],
    );
  }

  Future<void> _handleMyLocationPressed() async {
    if (!_isMapReady || _mapController == null || !mounted) return;

    try {
      geo.LocationPermission permission =
          await geo.Geolocator.checkPermission();
      if (permission == geo.LocationPermission.denied ||
          permission == geo.LocationPermission.deniedForever) {
        permission = await geo.Geolocator.requestPermission();
      }

      if (permission == geo.LocationPermission.denied ||
          permission == geo.LocationPermission.deniedForever) {
        return;
      }

      final position = await geo.Geolocator.getCurrentPosition(
        desiredAccuracy: geo.LocationAccuracy.high,
      );

      if (!mounted || _mapController == null) return;

      await _mapController!.animateCamera(
        CameraUpdate.newLatLngZoom(
          LatLng(position.latitude, position.longitude),
          18,
        ),
      );
    } catch (e) {
      debugPrint('GoongMap MyLocation error: $e');
    }
  }
}

class GoongMarker {
  final LatLng position;
  final String? title;
  final String? iconImage;
  final double? iconSize;

  const GoongMarker({
    required this.position,
    this.title,
    this.iconImage,
    this.iconSize,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is GoongMarker &&
          runtimeType == other.runtimeType &&
          position == other.position &&
          title == other.title;

  @override
  int get hashCode => position.hashCode ^ title.hashCode;
}

class GrabStyleMarker extends StatefulWidget {
  const GrabStyleMarker({
    super.key,
    this.icon,
    this.isDragging = false,
    this.color,
    this.size = 56,
  });

  final IconData? icon;
  final bool isDragging;
  final Color? color;
  final double size;

  @override
  State<GrabStyleMarker> createState() => _GrabStyleMarkerState();
}

class _GrabStyleMarkerState extends State<GrabStyleMarker>
    with SingleTickerProviderStateMixin {
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat(reverse: true);

    _pulseAnimation = Tween<double>(begin: 0.8, end: 1.2).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final markerColor = widget.color ?? AppColor.primary;
    final markerSize = widget.size;

    return SizedBox(
      width: markerSize + 20,
      height: markerSize + 40,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            bottom: 0,
            child: AnimatedBuilder(
              animation: _pulseAnimation,
              builder: (context, child) {
                return Transform.scale(
                  scale: widget.isDragging ? 1.0 : _pulseAnimation.value,
                  child: Container(
                    width: 24,
                    height: 12,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: markerColor.withOpacity(0.3),
                          blurRadius: 8,
                          spreadRadius: 2,
                        ),
                      ],
                    ),
                    child: CustomPaint(
                      painter: _ShadowPainter(color: markerColor),
                    ),
                  ),
                );
              },
            ),
          ),
          AnimatedPositioned(
            duration: const Duration(milliseconds: 150),
            curve: Curves.easeOut,
            bottom: widget.isDragging ? 16 : 8,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: markerSize,
                  height: markerSize,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        markerColor,
                        Color.lerp(markerColor, Colors.black, 0.2)!,
                      ],
                    ),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: markerColor.withOpacity(0.4),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                        spreadRadius: 2,
                      ),
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Container(
                        width: markerSize - 8,
                        height: markerSize - 8,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: Colors.white.withOpacity(0.3),
                            width: 2,
                          ),
                        ),
                      ),
                      Icon(
                        widget.icon ?? Icons.location_on,
                        color: Colors.white,
                        size: markerSize * 0.5,
                      ),
                    ],
                  ),
                ),
                CustomPaint(
                  size: const Size(16, 16),
                  painter: _MarkerTailPainter(color: markerColor),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MarkerTailPainter extends CustomPainter {
  final Color color;

  _MarkerTailPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Color.lerp(color, Colors.black, 0.2)!,
          color,
        ],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));

    final path = Path()
      ..moveTo(0, 0)
      ..lineTo(size.width / 2, size.height)
      ..lineTo(size.width, 0)
      ..close();

    canvas.drawPath(path, paint);

    final highlightPaint = Paint()
      ..color = Colors.white.withOpacity(0.2)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    canvas.drawLine(
      Offset(size.width * 0.15, 0),
      Offset(size.width / 2, size.height * 0.7),
      highlightPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _ShadowPainter extends CustomPainter {
  final Color color;

  _ShadowPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..shader = RadialGradient(
        colors: [
          color.withOpacity(0.4),
          color.withOpacity(0.1),
          Colors.transparent,
        ],
        stops: const [0.0, 0.5, 1.0],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));

    canvas.drawOval(
      Rect.fromLTWH(0, 0, size.width, size.height),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
