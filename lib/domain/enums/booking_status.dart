// // ignore_for_file: constant_identifier_names

// enum BookingStatus {
//   WAITING("Đang chờ", "waiting"),
//   LOOKING("Đang tìm", "looking"),
//   FOUND("Đã tìm thấy", "found"),
//   COMING("Đang đến", "coming"),
//   PROGRESS("Đang thực hiện", "progress"),
//   COMPLETED("Hoàn thành", "completed"),
//   CANCELED("Đã hủy", "canceled");

//   const BookingStatus(this.title, this.value);

//   final String title;
//   final String value;

//   static BookingStatus fromValue(String? value) {
//     return BookingStatus.values.firstWhere(
//       (status) => status.value == value,
//       orElse: () => BookingStatus.WAITING,
//     );
//   }
// }
