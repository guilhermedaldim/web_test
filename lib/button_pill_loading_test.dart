import 'package:flutter/material.dart';
import 'package:tim_ds/design_system/design_system.dart';

class PillLoadingTest extends StatefulWidget {
  const PillLoadingTest({super.key});

  @override
  State<PillLoadingTest> createState() => _PillLoadingTestState();
}

class _PillLoadingTestState extends State<PillLoadingTest> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 500),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 100),
                TimDSButtonPill(
                  text: 'Botão Normal',
                  //semanticsLabel: 'Botão Normal',
                  type: TimDSButtonPillTypes.containedBlue,
                  onPressed: () {},
                ),
                const SizedBox(height: 20),
                TimDSButtonPill(
                  text: 'Botão Carregando',
                  semanticsLabel: 'Botão Carregando',
                  loading: SizedBox(
                    width: 20,
                    height: 20,
                    child: Center(
                      child: CircularProgressIndicator(
                        color: context.timDSTheme.textLighter,
                        strokeWidth: 2,
                      ),
                    ),
                  ),
                  type: TimDSButtonPillTypes.containedBlue,
                  onPressed: () {},
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
