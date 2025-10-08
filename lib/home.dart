import 'package:flutter/material.dart';
import 'package:tim_ds/design_system/design_system.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int click = 0;

  int clickButton = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            const SizedBox(height: 24.0),
            Text(click.toString()),
            const SizedBox(height: 24.0),
            TimDSLink(
              text: 'Link',
              type: TimDSLinkTypes.blue,
              key: const Key('link'),
              onPressed: () {
                setState(() {
                  click++;
                });
              },
              semanticsLabel: 'semantics link',
            ),
            const SizedBox(height: 24.0),
            Text(clickButton.toString()),
            const SizedBox(height: 24.0),
            TimDSButtonPill(
              text: 'TIM Button',
              type: TimDSButtonPillTypes.containedBlue,
              key: const Key('button'),
              onPressed: () {
                setState(() {
                  clickButton++;
                });
              },
              semanticsLabel: 'semantics button',
            ),
          ],
        ),
      ),
    );
  }
}
