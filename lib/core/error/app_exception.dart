import 'package:carbooking/core/error/error_message.dart';

class AppException implements Exception {
  final dynamic _message;
  const AppException(this._message);

  String get message {
    if (_message is List && (_message).isNotEmpty) {
      final list =
          (_message).map((e) => ErrorMessage.get(e.toString())).toList();
      return list.join('\n');
    } else if (_message is String) {
      return ErrorMessage.get(_message);
    } else {
      return ErrorMessage.get('ServerUnknownError');
    }
  }

  dynamic get rawMessage => _message;

  @override
  String toString() {
    return 'AppException: $message';
  }
}

class ServerException extends AppException {
  const ServerException(super._message);
}

class NetworkException extends AppException {
  const NetworkException(super._message);
}

class UnexpectedException extends AppException {
  const UnexpectedException(super._message);
}
