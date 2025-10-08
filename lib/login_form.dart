import 'package:flutter/material.dart';
import 'package:tim_ds/design_system/design_system.dart';

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final controller = TextEditingController();
  FocusNode focusNode = FocusNode();
  FocusNode focusNode1 = FocusNode();

  @override
  Widget build(BuildContext context) {
    return TimDSInputForm(
      key: GlobalKey(),
      focusNode: focusNode,
      labelText: 'Input sem "onIconPress"',
      padding: const EdgeInsets.only(bottom: 4),
      type: TimDSInputFormTypes.black,
      hintText: 'DDD + número da TIM',
      controller: controller,
      maxLength: 13,
      icon: TimDSIcons.basic_eye,
      onIconPress: () {
        focusNode.unfocus();
      }, // Descomentar linha para replicar o problema.
    );
  }
}
