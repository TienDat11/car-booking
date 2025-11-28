part of 'register_success_screen.dart';

mixin RegisterSuccessScreenMixin on State<RegisterSuccessScreen> {
  void onPressedToLogin() {
    context.router.replaceAll([RoleSelectionRoute(authScreenType: AuthScreenType.login)]);
  }
}
