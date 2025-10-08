import 'package:flutter/material.dart';
import 'package:tim_ds/design_system/design_system.dart';

class AvatarAIPage extends StatefulWidget {
  const AvatarAIPage({super.key});

  @override
  State<AvatarAIPage> createState() => _AvatarAIPageState();
}

class _AvatarAIPageState extends State<AvatarAIPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TimDSAppBar(
        title: 'Colors Page',
        type: TimDSAppBarTypes.blue,
        leading: true,
        onPressedLeading: () => Navigator.pop(context),
      ),
      backgroundColor: context.timDSTheme.backgroundLighter,
      body: const Center(
        child: TimDSAvatarAI(),
      ),
    );
  }
}
