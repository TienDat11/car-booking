// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:geolocator/geolocator.dart';
// import 'package:http/http.dart' as http;
// import 'package:flutter_map/flutter_map.dart';
// import 'package:latlong2/latlong.dart';

// void main() {
//   runApp(MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Location Tracker',
//       theme: ThemeData(
//         primarySwatch: Colors.blue,
//       ),
//       home: LocationTracker(),
//     );
//   }
// }

// class LocationTracker extends StatefulWidget {
//   const LocationTracker({super.key});

//   @override
//   _LocationTrackerState createState() => _LocationTrackerState();
// }

// class _LocationTrackerState extends State<LocationTracker> {
//   // Vị trí ban đầu của người dùng
//   Position? initialPosition;

//   // Vị trí hiện tại của người dùng
//   Position? currentPosition;

//   // Vị trí từ địa chỉ nhập vào
//   LatLng? addressPosition;

//   // Khoảng cách để kiểm tra (3m)
//   final double distanceThreshold = 100.0; // 3 meters

//   // Controller cho bản đồ
//   final MapController _mapController = MapController();

//   // Controller cho TextField
//   final TextEditingController _addressController = TextEditingController();

//   // Khoảng cách từ vị trí hiện tại đến địa chỉ
//   double? distanceToAddress;

//   @override
//   void initState() {
//     super.initState();
//     _getInitialLocation(); // Lấy vị trí ban đầu khi app bắt đầu
//   }

//   // Lấy vị trí ban đầu của người dùng
//   Future<void> _getInitialLocation() async {
//     bool serviceEnabled;
//     LocationPermission permission;

//     // Kiểm tra dịch vụ vị trí
//     serviceEnabled = await Geolocator.isLocationServiceEnabled();
//     if (!serviceEnabled) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Dịch vụ vị trí chưa được kích hoạt')),
//       );
//       return;
//     }

//     // Kiểm tra quyền truy cập vị trí
//     permission = await Geolocator.checkPermission();
//     if (permission == LocationPermission.denied) {
//       permission = await Geolocator.requestPermission();
//       if (permission != LocationPermission.whileInUse &&
//           permission != LocationPermission.always) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text('Quyền truy cập vị trí bị từ chối')),
//         );
//         return;
//       }
//     }

//     // Lấy vị trí ban đầu
//     try {
//       Position position = await Geolocator.getCurrentPosition(
//           desiredAccuracy: LocationAccuracy.high);

//       setState(() {
//         initialPosition = position;
//         // Di chuyển bản đồ đến vị trí ban đầu
//         if (initialPosition != null) {
//           _mapController.move(
//             LatLng(initialPosition!.latitude, initialPosition!.longitude),
//             15.0, // Zoom level
//           );
//         }
//       });

//       // Bắt đầu theo dõi vị trí người dùng
//       _startLocationUpdates();
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Lỗi khi lấy vị trí: $e')),
//       );
//     }
//   }

//   // Theo dõi thay đổi vị trí người dùng
//   void _startLocationUpdates() {
//     Geolocator.getPositionStream(
//       locationSettings: const LocationSettings(
//         accuracy: LocationAccuracy.high,
//         distanceFilter: 0, // Cập nhật vị trí liên tục (realtime)
//       ),
//     ).listen((Position position) {
//       setState(() {
//         currentPosition = position;

//         // Kiểm tra nếu vị trí hiện tại cách vị trí ban đầu > 3m
//         if (initialPosition != null) {
//           double distanceInMeters = Geolocator.distanceBetween(
//             initialPosition!.latitude,
//             initialPosition!.longitude,
//             position.latitude,
//             position.longitude,
//           );

//           if (distanceInMeters >= distanceThreshold) {
//             // Nếu khoảng cách > 3m, cập nhật vị trí ban đầu
//             initialPosition = position;
//             print(
//                 'Vị trí ban đầu đã cập nhật: ${position.latitude}, ${position.longitude}');
//             // Di chuyển bản đồ đến vị trí mới
//             _mapController.move(
//               LatLng(position.latitude, position.longitude),
//               15.0,
//             );
//           }
//         }

//         // Tính khoảng cách đến địa chỉ nếu có
//         if (addressPosition != null && currentPosition != null) {
//           distanceToAddress = Geolocator.distanceBetween(
//             currentPosition!.latitude,
//             currentPosition!.longitude,
//             addressPosition!.latitude,
//             addressPosition!.longitude,
//           );
//         }
//       });
//     });
//   }

//   // Lấy tọa độ từ LocationIQ (API)
//   Future<void> getLocationFromAddress(String address) async {
//     final apiKey =
//         'pk.705c2febd362786504542f9a2f828d02'; // Thay bằng API Key của bạn
//     final url =
//         'https://us1.locationiq.com/v1/search.php?key=$apiKey&q=$address&format=json';

//     try {
//       final response = await http.get(Uri.parse(url));

//       if (response.statusCode == 200) {
//         final data = jsonDecode(response.body);
//         final lat = double.parse(data[0]['lat']);
//         final lon = double.parse(data[0]['lon']);

//         setState(() {
//           addressPosition = LatLng(lat, lon);
//           // Di chuyển bản đồ đến vị trí địa chỉ
//           _mapController.move(LatLng(lat, lon), 15.0);

//           // Tính khoảng cách từ vị trí hiện tại đến địa chỉ
//           if (currentPosition != null) {
//             distanceToAddress = Geolocator.distanceBetween(
//               currentPosition!.latitude,
//               currentPosition!.longitude,
//               lat,
//               lon,
//             );
//           }
//         });
//       } else {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text('Không thể lấy tọa độ từ địa chỉ')),
//         );
//       }
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Lỗi: $e')),
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Location Tracker'),
//       ),
//       body: Column(
//         children: [
//           // Bản đồ chiếm 2/3 màn hình
//           Expanded(
//             flex: 2,
//             child: FlutterMap(
//               mapController: _mapController,
//               options: MapOptions(
//                 initialCenter: initialPosition != null
//                     ? LatLng(
//                         initialPosition!.latitude, initialPosition!.longitude)
//                     : LatLng(0, 0), // Vị trí mặc định nếu chưa có
//                 initialZoom: 15.0,
//               ),
//               children: [
//                 TileLayer(
//                   urlTemplate:
//                       'https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png',
//                   subdomains: ['a', 'b', 'c'],
//                 ),
//                 MarkerLayer(
//                   markers: [
//                     // Điểm đánh dấu vị trí ban đầu
//                     if (initialPosition != null)
//                       Marker(
//                         point: LatLng(initialPosition!.latitude,
//                             initialPosition!.longitude),
//                         child: Icon(
//                           Icons.location_pin,
//                           color: Colors.red,
//                           size: 40,
//                         ),
//                       ),
//                     // Điểm đánh dấu vị trí hiện tại
//                     if (currentPosition != null)
//                       Marker(
//                         point: LatLng(currentPosition!.latitude,
//                             currentPosition!.longitude),
//                         child: Icon(
//                           Icons.location_pin,
//                           color: Colors.blue,
//                           size: 40,
//                         ),
//                       ),
//                     // Điểm đánh dấu vị trí từ địa chỉ
//                     if (addressPosition != null)
//                       Marker(
//                         point: addressPosition!,
//                         child: Icon(
//                           Icons.location_pin,
//                           color: Colors.green,
//                           size: 40,
//                         ),
//                       ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//           // Phần thông tin và nhập địa chỉ
//           Expanded(
//             flex: 1,
//             child: Padding(
//               padding: const EdgeInsets.all(8.0),
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.spaceAround,
//                 children: <Widget>[
//                   // Nhập địa chỉ
//                   TextField(
//                     controller: _addressController,
//                     decoration: InputDecoration(
//                       labelText: 'Nhập địa chỉ',
//                       border: OutlineInputBorder(),
//                     ),
//                     onSubmitted: (value) {
//                       if (value.isNotEmpty) {
//                         getLocationFromAddress(value);
//                       }
//                     },
//                   ),

//                   initialPosition != null
//                       ? Text(
//                           'Vị trí ban đầu: ${initialPosition!.latitude}, ${initialPosition!.longitude}')
//                       : Text('Đang lấy vị trí ban đầu...'),
//                   currentPosition != null
//                       ? Text(
//                           'Vị trí hiện tại: ${currentPosition!.latitude}, ${currentPosition!.longitude}')
//                       : Text('Đang lấy vị trí hiện tại...'),
//                   addressPosition != null
//                       ? Text(
//                           'Địa chỉ: ${addressPosition!.latitude}, ${addressPosition!.longitude}')
//                       : Text('Chưa nhập địa chỉ'),
//                   distanceToAddress != null
//                       ? Text('Khoảng cách đến địa chỉ: $distanceToAddress mét')
//                       : Text('Chưa tính khoảng cách'),
//                   ElevatedButton(
//                     onPressed: _getInitialLocation,
//                     child: Text('Lấy lại vị trí ban đầu'),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   @override
//   void dispose() {
//     _addressController.dispose();
//     super.dispose();
//   }
// }
