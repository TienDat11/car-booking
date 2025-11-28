import 'package:carbooking/core/utils/string_utils.dart';
import 'package:carbooking/core/constants/app_svgs.dart';
import 'package:carbooking/domain/entities/wallet/wallet_history_entity.dart';
import 'package:carbooking/domain/enums/subscription_type.dart';

enum WalletTransactionType {
  DEPOSIT('deposit', AppSvgs.arrowTopCircleSvg, 'Nạp điểm vào ví điểm', 'Nạp điểm', true),
  WITHDRAW('withdraw', AppSvgs.arrowDownCircleSvg, 'Rút điểm về tài khoản', 'Rút điểm', false),
  TRANSFER('transfer', AppSvgs.arrowRightCircleSvg, 'Chuyển điểm tới tài khoản', 'Chuyển điểm', false),
  BOOKING('booking', AppSvgs.tablerCarFilledSvg, 'Đặt xe', 'Đặt xe', true),
  RECEIVED('received', AppSvgs.arrowRightCircleSvg, 'Nhận điểm từ tài khoản', 'Nhận điểm', true),
  DRIVE('drive', AppSvgs.rideForGuestIc, 'Chở khách', 'Chở khách', false),
  SUBSCRIPTION('subscription', AppSvgs.subscriptionIc, 'Gia hạn hoạt động', 'Gia hạn hoạt động', false);

  const WalletTransactionType(
    this.value,
    this.icon,
    this.title,
    this.detail,
    this.isIncrease,
  );

  final String value;
  final String title;
  final String icon;
  final String detail;
  final bool isIncrease;

  static WalletTransactionType fromValue(String? value) {
    return WalletTransactionType.values.firstWhere(
      (e) => e.value == value,
      orElse: () => WalletTransactionType.DEPOSIT,
    );
  }

  static WalletTransactionType fromDetail(String? detail) {
    return WalletTransactionType.values.firstWhere(
      (e) => e.detail == detail,
      orElse: () => WalletTransactionType.DEPOSIT,
    );
  }

  String buildDynamicTitle(WalletHistoryEntity walletHistory) {
    final userNameReceived = walletHistory.transactionId.userRequestData.fullName ?? '';
    final userNameTransfer = walletHistory.transactionId.userAcceptData.fullName ?? '';
    final pickUp = walletHistory.tripId?.pickupLocationId?.address ?? '';
    final dropOff = walletHistory.tripId?.dropoffLocationId?.address ?? '';

    switch (this) {
      case WalletTransactionType.TRANSFER:
        return 'Chuyển điểm tới $userNameTransfer';
      case WalletTransactionType.RECEIVED:
        return 'Nhận điểm từ $userNameReceived';
      case WalletTransactionType.SUBSCRIPTION:
        final subType = walletHistory.subscriptionType;
        if (subType == SubscriptionType.daily_subscription) {
          return "Gia hạn hoạt động - Gói ngày";
        } else if (subType == SubscriptionType.monthly_subscription) {
          return "Gia hạn hoạt động - Gói tháng";
        }
        return "Gia hạn hoạt động";
      case WalletTransactionType.DRIVE:
        return "Chở Khách: ${pickUp.firstPart} → ${dropOff.firstPart}";
      case WalletTransactionType.BOOKING:
        return "Đặt Xe: ${pickUp.firstPart} → ${dropOff.firstPart}";
      default:
        return title;
    }
  }
}

class WalletTransactionMapper {
  static WalletHistoryEntity mapWithCurrentUser(
    WalletHistoryEntity item,
    String currentUserId,
  ) {
    final type = item.type;

    if (type == WalletTransactionType.TRANSFER) {
      final userAcceptId = item.transactionId.userAcceptData.userId;
      final userRequestId = item.transactionId.userRequestData.userId;
      if (userRequestId == currentUserId) {
        return item.copyWith(type: WalletTransactionType.TRANSFER);
      } else if (userAcceptId == currentUserId) {
        return item.copyWith(type: WalletTransactionType.RECEIVED);
      }
    }

    if (type == WalletTransactionType.BOOKING || type == WalletTransactionType.DRIVE) {
      final userDriverId = item.transactionId.userAcceptData.userId;
      final userPartnerId = item.transactionId.userRequestData.userId;
      if (userDriverId == currentUserId) {
        return item.copyWith(type: WalletTransactionType.DRIVE);
      } else if (userPartnerId == currentUserId) {
        return item.copyWith(type: WalletTransactionType.BOOKING);
      }
    }

    return item;
  }

  static List<WalletHistoryEntity> mapListWithCurrentUser(
    List<WalletHistoryEntity> list,
    String currentUserId,
  ) {
    return list.map((item) => mapWithCurrentUser(item, currentUserId)).toList();
  }
}
