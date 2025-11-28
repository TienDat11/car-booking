// Project imports:
import 'package:carbooking/core/error/app_exception.dart';
import 'package:carbooking/data/request/auth/forgot_password_request_body.dart';
import 'package:carbooking/data/request/auth/forgot_password_reset_body.dart';
import 'package:carbooking/data/request/auth/forgot_password_verify_body.dart';
import 'package:carbooking/data/request/auth/login_body.dart';
import 'package:carbooking/data/request/auth/register_body.dart';
import 'package:carbooking/domain/entities/auth/auth_tokens_entity.dart';
import 'package:carbooking/domain/enums/enum.dart';

abstract class AuthRepository {
  Future<AuthTokensEntity> register(RegisterBody registerRequest);

  Future<AuthTokensEntity> login(LoginBody loginRequest, UserType userType);

  Future<void> forgotPasswordRequest(ForgotPasswordRequestBody request);

  Future<String> forgotPasswordVerify(ForgotPasswordVerifyBody request);

  Future<void> forgotPasswordReset(ForgotPasswordResetBody request);

  Future<void> logout();
}
