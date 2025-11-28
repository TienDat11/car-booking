import 'package:carbooking/domain/enums/account_status.dart';
import 'package:carbooking/domain/enums/enum.dart';
import 'package:carbooking/domain/enums/subscription_type.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_entity.freezed.dart';

@freezed
class UserEntity with _$UserEntity {
  const factory UserEntity({
    required String id,
    required String phone,
    required String password,
    required String fullName,
    required String userType,
    required UserType role,
    required String otp,
    required String licensePlate,
    required VehicleType vehicleType,
    required String vehicleBrand,
    required String vehicleColor,
    required bool isOnline,
    required bool autoRenewal,
    DateTime? subscriptionEndDate,
    SubscriptionType? subscriptionType,
    required AccountStatus status,
    required bool isDriver,
    required DateTime createdAt,
    required DateTime updatedAt,
    required DateTime lastLogin,
    required DateTime lockedAt,
    required String lockedReason,
  }) = _UserEntity;
}
