// import 'package:carbooking/domain/entities/chat/latest_message_entity.dart';
// import 'package:carbooking/domain/entities/chat/sender_readby_entity.dart';
// import 'package:carbooking/domain/entities/chat/socket_message_entity.dart';

// extension SocketMessageMapper on SocketMessageEntity {
//   LatestMessageEntity toLatestMessageEntity({
//     required String currentUserId,
//     required String currentUserName,
//   }) {
//     return LatestMessageEntity(
//       id: '', // socket chưa có id message
//       content: content,
//       sender: SenderReadbyEntity(
//         id: '',
//         phone: '',
//         fullName: '',
//         userType: '', // có thể map từ local userType nếu có
//       ),
//       chat: chat,
//       readBy: [],
//       type: 'text',
//       createdAt: DateTime.now(),
//       updatedAt: DateTime.now(),
//     );
//   }
// }
