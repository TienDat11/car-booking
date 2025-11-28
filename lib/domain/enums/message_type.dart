enum MessageType {
  text('text'),
  file('file');

  const MessageType(this.value);

  final String value;

  static MessageType fromValue(String? value) {
    return MessageType.values.firstWhere(
      (e) => e.value == value,
      orElse: () => MessageType.text,
    );
  }
}