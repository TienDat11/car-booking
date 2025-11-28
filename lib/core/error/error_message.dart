class ErrorMessage {
  static final Map<String, String> _error = {
    // ===== Lỗi từ backend (khớp ErrCode) =====
    'UserNotFound':
        'Số điện thoại chưa đăng ký tài khoản. Vui lòng kiểm tra lại!',
    'PasswordDoesNotMatch': 'Mật khẩu không chính xác. Vui lòng nhập lại!',
    'PhoneNumberNotFound': 'Không tìm thấy số điện thoại.',
    'PhoneNumberMustContainOnlyDigits': 'Số điện thoại không hợp lệ.',
    'UserDeviceNotAuthorized':
        'Thiết bị chưa được cấp quyền sử dụng tài khoản này.',
    'InvalidOrExpiredOTP':
        'Mã OTP không hợp lệ hoặc đã hết hạn. Vui lòng thử lại!',
    'LicensePlateAlreadyExists': 'Biển số xe đã được đăng ký',
    'LicensePlateAndVehicleTypeAreRequiredForDrivers':
        'Thiếu biển số hoặc loại xe (đối với tài xế).',
    'PhoneNumberAlreadyRegistered': 'Số điện thoại đã được đăng ký.',
    'ThisLoginMethodIsOnlyForPartners':
        'Phương thức đăng nhập này chỉ dành cho đối tác.',
    'InvalidFullName': 'Họ và tên không hợp lệ.',
    'ThisLoginMethodIsOnlyForDrivers':
        'Phương thức đăng nhập này chỉ dành cho tài xế.',
    'UserMustBeActiveToUpdateSubscription':
        'Người dùng phải ở trạng thái hoạt động để cập nhật gói.',
    'SubscriptionUpdateOnlyAvailableForDrivers':
        'Chỉ tài xế mới có thể cập nhật gói.',
    'ReasonIsRequiredWhenLockingUser':
        'Cần cung cấp lý do khi khoá người dùng.',
    'OnlyDriverCanHaveSubscription': 'Chỉ tài xế mới có thể có gói dịch vụ.',
    'UnauthorizedToUpdateSubscription': 'Bạn không có quyền cập nhật gói.',
    'UnauthorizedToDeleteUser': 'Bạn không có quyền xoá người dùng.',
    'UnauthorizedToViewUser': 'Bạn không có quyền xem thông tin người dùng.',
    'UnauthorizedToUpdateUser': 'Bạn không có quyền cập nhật người dùng.',
    'UnauthorizedToRestoreUser': 'Bạn không có quyền khôi phục người dùng.',
    'OnlyDriverCanUpdateVehicleInfo':
        'Chỉ tài xế mới có thể cập nhật thông tin xe.',
    'UserPermissionDenied': 'Bạn không có quyền truy cập.',
    'UserNotStaff': 'Người dùng không phải nhân viên.',
    'UserWasDeletedCantNotTransfer': 'Người dùng không tồn tại',
    'StaffCodeAlreadyExists': 'Mã nhân viên đã tồn tại.',
    'UnauthorizedToChangePassword': 'Bạn không có quyền đổi mật khẩu.',
    'confirmPassword must be a string':
        'Trường xác nhận mật khẩu không hợp lệ. Vui lòng nhập lại mật khẩu bằng ký tự chữ và số.',
    'CreateStaffFailed': 'Tạo nhân viên thất bại.',
    'UpdateStaffFailed': 'Cập nhật thông tin nhân viên thất bại.',
    'UserWasLockedCantNotBookTrip': 'Tài khoản của bạn hiện đang bị tạm khóa. Vui lòng liên hệ Bộ phận Quản trị (Admin) để được hỗ trợ kiểm tra và mở khóa tài khoản.' ,
    'WalletNotFound': 'Không tìm thấy ví.',
    'WalletHistoryNotFound': 'Không tìm thấy lịch sử ví.',
    'WalletHistoryReceiverInfoRequired':
        'Thiếu thông tin người nhận trong lịch sử ví.',
    'TransactionNotFound': 'Không tìm thấy giao dịch.',
    'TransactionIsCompleted': 'Giao dịch đã hoàn tất.',
    'TransactionIsCanceled': 'Giao dịch đã bị huỷ.',

    'WalletNotEnoughPoint': 'Ví không đủ điểm.',
    'NotEnoughPoint': 'Không đủ điểm.',
    'WalletInvalidDepositAmount': 'Số tiền nạp vào ví không hợp lệ.',

    'FileIsTooLarge': 'Tệp quá lớn.',
    'UserQrFileNotFound': 'Không tìm thấy mã QR của người dùng.',
    'QrPaymentNotFound': 'Không tìm thấy thông tin thanh toán QR.',
    'RoomNotFound': 'Không tìm thấy phòng.',
    'MessageNotFound': 'Không tìm thấy tin nhắn.',
    'LocationNotFound': 'Không tìm thấy vị trí.',
    'LocationNeedStateOrCityOrCityDistrict':
        'Cần có Tỉnh/Thành phố hoặc Quận/Huyện.',
    'NotificationNotFound': 'Không tìm thấy thông báo.',
    'AlertDeviceIdInvalid': 'ID thiết bị cảnh báo không hợp lệ.',
    'AlertUnableToSend': 'Không thể gửi cảnh báo.',

    'TripNotFound': 'Không tìm thấy chuyến đi.',
    'TripStatusIsWrong': 'Trạng thái chuyến đi không hợp lệ.',
    'TripReasonRequired': 'Cần cung cấp lý do cho chuyến đi.',
    'TripReasonIsWrong': 'Lý do chuyến đi không hợp lệ.',
    'TripAlreadyExists': 'Chuyến đi đã tồn tại.',
    'TripConflictTime': 'Chuyến đi bị trùng thời gian.',
    'TripHaveAnotherDriver': 'Chuyến đi đã có tài xế khác.',
    'YouArePartnerInThisTrip': 'Bạn là đối tác trong chuyến đi này.',
    'YouDontHavePermissionToAddThisTrip':
        'Bạn không có quyền thêm chuyến đi này.',
    'YouCantAcceptThisTripAfterCancelThis':
        'Bạn không thể nhận lại chuyến đi sau khi đã huỷ.',
    'FinishTheTripBeforeAcceptingNew':
        'Vui lòng hoàn tất chuyến hiện tại trước khi nhận chuyến mới.',
    'FinishTheTripInstantBeforeAcceptingNew':
        'Vui lòng hoàn tất chuyến đi ngay lập tức trước khi nhận chuyến mới.',
    'TripNotInWarningState': 'Chuyến đi không ở trạng thái cảnh báo.',
    'OnGoingTripCannotUpdate': 'Không thể cập nhật khi chuyến đi đang diễn ra.',

    'ExistsTripDepositInAnHour':
        'Đã tồn tại chuyến đặt cọc trong vòng 1 giờ gần đây.',
    'NotTripDeposit': 'Chuyến đi này không phải chuyến đặt cọc.',

    'StatusPartnerNotAllow': 'Trạng thái đối tác không cho phép thao tác này.',
    'UserNotDriver': 'Người dùng không phải tài xế.',
    'VehicleTypeNotMatch': 'Loại xe không phù hợp với chuyến đi.',
    'WrongAmountForTrip': 'Số tiền cho chuyến đi không hợp lệ.',

    'DateMustBeGreaterThanNow':
        'Ngày đi / thời gian đón phải lớn thời điểm hiện tại. Vui lòng chọn lại.',
    'DateEndMustBeGreaterThanStart': 'Ngày kết thúc phải lớn hơn ngày bắt đầu.',
    'TimeStartMustBeLessThanNow':
        'Thời gian bắt đầu phải trước thời điểm hiện tại.',
    'TimeEndMustBeLessThanNow':
        'Thời gian kết thúc phải trước thời điểm hiện tại.',
    'TimeStartMustBeLessThanTimeEnd':
        'Thời gian bắt đầu phải nhỏ hơn thời gian kết thúc.',

    'PointMustBeGreaterThan0': 'Điểm phải lớn hơn 0.',
    'RosePriceMustBeGreaterThan1000': 'Hoa hồng phải lớn hơn 1000.',
    'CustomerPriceMustBeGreaterThan0': 'Giá khách hàng phải lớn hơn 0.',
    'RosePriceMustBeGreaterThan0': 'Hoa hồng phải lớn hơn 0.',

    'NameLengthInvalid': 'Độ dài tên không hợp lệ.',
    'NameFormatInvalid': 'Tên không đúng định dạng.',
    'NameAcceptLengthFrom2To50': 'Tên phải từ 2 đến 50 ký tự.',
    'NameRequired': 'Tên chủ tài khoản là bắt buộc.',
    'NameLengthMinInvalid': 'Tên tối thiểu 2 ký tự.',
    'NameLengthMaxInvalid': 'Tên tối đa 100 ký tự.',

    'ReceiverAccountNumberInvalid': 'Số tài khoản người nhận không hợp lệ.',
    'ReceiverAccountNumberRequired': 'Số tài khoản người nhận là bắt buộc.',
    'ReceiverAccountNumberLengthInvalid':
        'Độ dài số tài khoản người nhận không hợp lệ.',
    'ReceiverAccountNumberLengthFrom6To20':
        'Số tài khoản người nhận phải từ 6 đến 20 số.',
    'ReceiverAccountNumberLengthMinInvalid':
        'Số tài khoản người nhận phải tối thiểu 2 ký tự.',
    'ReceiverAccountNumberLengthMaxInvalid':
        'Số tài khoản người nhận tối đa 30 ký tự.',
    'ReceiverAccountNumberFormatInvalid':
        'Số tài khoản người nhận chỉ được chứa số.',

    'ReceiverBankNameRequired': 'Tên ngân hàng là bắt buộc.',
    'ReceiverBankNameFormatInvalid': 'Tên ngân hàng không đúng định dạng.',
    'ReceiverBankNameLengthInvalid': 'Độ dài tên ngân hàng không hợp lệ.',
    'ReceiverBankNameLengthFrom2To100':
        'Tên ngân hàng phải từ 2 đến 100 ký tự.',
    'ReceiverBankNameMinLengthIs2': 'Tên ngân hàng tối thiểu 2 ký tự.',
    'ReceiverBankNameMaxLengthIs100': 'Tên ngân hàng tối đa 100 ký tự.',

    'LicensePlateMustMatchVietnameseFormat':
        'Biển số xe không hợp lệ. Vui lòng nhập theo định dạng: 43E-123.45',

    'PasswordMustContainAtLeast8CharactersWithNumbersAndLetters':
        'Mật khẩu phải có ít nhất 8 ký tự bao gồm cả chữ và số',
    'UserNameWrong':
        'Tên người nhận phải khới với Số điện thoại/ Tài khoản đã đăng ký',
    'WalletCantTransferYourself': 'Không thể chuyển tiền cho chính mình',
    // ===== Lỗi nội bộ / client =====
    'ConnectionTimeout': 'Kết nối quá lâu, vui lòng thử lại.',
    'RequestCancelled': 'Yêu cầu đã bị huỷ.',
    'NoInternetConnection': 'Không có kết nối Internet.',
    'UnexpectedError': 'Đã xảy ra lỗi không xác định. Vui lòng thử lại sau.',
    'ServerError': 'Lỗi máy chủ.',
    'ServerUnknownError': 'Lỗi không xác định từ máy chủ.',
  };

  static String get(String? message) {
    if (message == null || message.trim().isEmpty) {
      return 'Đã xảy ra lỗi không xác định. Vui lòng thử lại sau.';
    }
    return _error[message] ?? message;
  }
}
