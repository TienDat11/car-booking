import 'dart:async';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:map4d_map/map4d_map.dart';

class Map4dCustom extends StatefulWidget {
  const Map4dCustom({
    super.key,
    this.initialCameraPosition,
    this.onCameraMove,
    this.onMapCreated,
    this.markers = const {},
    this.onMarkerTap,
    this.location,
  });

  final MFCameraPosition? initialCameraPosition;
  final void Function(MFCameraPosition)? onCameraMove;
  final void Function(MFMapViewController)? onMapCreated;
  final Set<MFMarker> markers;
  final void Function(MFMarkerId)? onMarkerTap;
  final MFLatLng? location;

  @override
  State<Map4dCustom> createState() => _Map4dCustomState();
}

class _Map4dCustomState extends State<Map4dCustom> {
  final Completer<MFMapViewController> _controller = Completer();
  MFMapViewController? _mapController;
  bool _mapReady = false;
  MFCameraPosition? _currentCameraPosition;

  @override
  void initState() {
    super.initState();
    _currentCameraPosition = widget.initialCameraPosition ??
        const MFCameraPosition(
          target: MFLatLng(21.0285, 105.8542),
          zoom: 18.0,
        );
  }

  @override
  void dispose() {
    _mapReady = false;
    _mapController = null;
    super.dispose();
  }

  @override
  void didUpdateWidget(Map4dCustom oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.location != null &&
        widget.location != oldWidget.location &&
        _mapReady) {
      _moveToLocation(widget.location!);
    }
  }

  Future<void> _moveToLocation(MFLatLng location) async {
    if (!_mapReady || !mounted) return;
    final controller = _mapController;
    if (controller == null) return;

    try {
      await controller.animateCamera(
        MFCameraUpdate.newLatLngZoom(location, 18),
      );
      if (mounted) {
        setState(() {
          _currentCameraPosition = MFCameraPosition(
            target: location,
            zoom: 18,
          );
        });
      }
    } catch (e) {
      debugPrint('⚠️ Map4D animateCamera failed: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final cameraPosition = _currentCameraPosition ??
        const MFCameraPosition(target: MFLatLng(21.0285, 105.8542), zoom: 18);

    final markers = widget.location != null
        ? {
            ...widget.markers,
            MFMarker(
              markerId: MFMarkerId(
                '${widget.location!.latitude}_${widget.location!.longitude}',
              ),
              position: widget.location!,
              infoWindow: MFInfoWindow(
                title: 'Current Location',
                snippet:
                    'Lat: ${widget.location!.latitude}, Lng: ${widget.location!.longitude}',
              ),
            ),
          }
        : widget.markers;

    return Stack(
      children: [
        MFMapView(
          initialCameraPosition: cameraPosition,
          markers: markers,
          onCameraMove: (position) {
            if (!mounted) return;
            _currentCameraPosition = position;
            widget.onCameraMove?.call(position);
          },
          onMapCreated: (controller) async {
            _controller.complete(controller);
            _mapController = controller;
            _mapReady = true;
            widget.onMapCreated?.call(controller);
            // delay nhỏ để tránh verifyMap khi Surface chưa ready
            await Future.delayed(const Duration(milliseconds: 300));
          },
          buildingsEnabled: false,
          myLocationEnabled: true,
          myLocationButtonEnabled: false,
        ),
        Positioned(
          bottom: 145,
          right: 16,
          child: FloatingActionButton.small(
            heroTag: 'myLocationBtn',
            backgroundColor: Colors.white,
            elevation: 4,
            onPressed: _handleMyLocationPressed,
            child: const Icon(Icons.my_location,
                color: Colors.blueAccent, size: 20),
          ),
        ),
      ],
    );
  }

  Future<void> _handleMyLocationPressed() async {
    if (!_mapReady || _mapController == null) return;

    try {
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        permission = await Geolocator.requestPermission();
      }
      final position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high);

      if (!mounted || _mapController == null) return;

      await _mapController!.animateCamera(
        MFCameraUpdate.newLatLngZoom(
          MFLatLng(position.latitude, position.longitude),
          18,
        ),
      );
    } catch (e) {
      debugPrint('⚠️ MyLocation pressed error: $e');
    }
  }
}
