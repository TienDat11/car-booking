// Flutter imports:
import 'package:flutter/cupertino.dart';

// Project imports:
import 'package:carbooking/generated/l10n.dart';

extension AppTexts on BuildContext {
  String get helloWorld => S.of(this).helloWorld;
  String get login => S.of(this).login;
  String get pleaseEntering => S.of(this).pleaseEntering;
}
