// Flutter imports:
import 'package:flutter/material.dart';

class FlexibleScrollView extends StatelessWidget {
  final Widget child;
  const FlexibleScrollView({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Flexible(
      child: SingleChildScrollView(
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () => FocusScope.of(context).unfocus(),
          child: child,
        ),
      ),
    );
  }
}
