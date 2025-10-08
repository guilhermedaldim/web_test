import 'package:flutter/material.dart';
import 'package:tim_ds/design_system/design_system.dart';

class TokenPage extends StatefulWidget {
  const TokenPage({super.key});

  @override
  State<TokenPage> createState() => _TokenPageState();
}

class _TokenPageState extends State<TokenPage> {
  final controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TimDSAppBar(
        title: 'Código de verificação',
        type: TimDSAppBarTypes.white,
        leading: true,
        onPressedLeading: () => Navigator.pop(context),
      ),
      body: Padding(
        padding: const EdgeInsets.only(top: 100.0),
        child: Center(
          child: TimDSInputToken(
            type: TimDSInputTokenTypes.black,
            controller: controller,
            length: 3,
            autofocus: true,
            validator: (value) {
              return null;
            },
          ),
        ),
      ),
    );
  }
}
