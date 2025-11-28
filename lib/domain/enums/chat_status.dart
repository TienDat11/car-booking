// ignore_for_file: constant_identifier_names

enum ChatStatus {
  CONNECTION("Kết nối", "connection"),
  DISCONNECTED("Mất kết nối", "disconnected"),
  TYPING("Đang nhập", "typing"),
  IDLE("Không hoạt động", "idle");

  const ChatStatus(this.title, this.value);

  final String title;
  final String value;

  static ChatStatus fromValue(String? value) {
    return ChatStatus.values.firstWhere(
      (status) => status.value == value,
      orElse: () => ChatStatus.IDLE,
    );
  }
}
