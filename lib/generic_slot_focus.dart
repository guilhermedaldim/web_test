import 'package:flutter/material.dart';
import 'package:tim_ds/design_system/design_system.dart';

class UpgradeFlutter extends StatefulWidget {
  const UpgradeFlutter({super.key});

  @override
  State<UpgradeFlutter> createState() => _UpgradeFlutterState();
}

class _UpgradeFlutterState extends State<UpgradeFlutter> {
  final controller1 = TextEditingController();
  final controller2 = TextEditingController();
  final controller3 = TextEditingController();
  final controller4 = TextEditingController();

  FocusNode focusNode = FocusNode();
  FocusNode focusNode1 = FocusNode();
  FocusNode focusNode2 = FocusNode();
  FocusNode focusNode3 = FocusNode();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: Column(
            children: [
              const SizedBox(height: 50),
              TimDSInputShareCopy(
                text: 'Lorem ipsum',
                color: TimDSInputShareCopyColorSchemes.black,
                type: TimDSInputShareCopyTypes.horizontal,
                onCopyPress: () {},
                onSharedPress: () {},
              ),
              const SizedBox(height: 8),
              TimDSInputToken(
                type: TimDSInputTokenTypes.black,
                controller: TextEditingController(),
                validator: (value) {
                  return '';
                },
              ),
              const SizedBox(height: 8),
              TimDSGenericSlot(
                type: TimDSGenericSlotTypes.white,
                padding: EdgeInsets.zero,
                contentPadding: const EdgeInsets.symmetric(
                  vertical: 40.0,
                  horizontal: 24.0,
                ),
                bottomBorderColor: context.timDSTheme.borderMediumLight,
                onPressed: () {},
                title: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Lorem ipsum',
                          style: TimDSTypography.paragraphM.copyWith(
                            fontWeight: TimDSFontWeights.medium,
                            color: context.timDSTheme.textDarker,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '',
                          style: TimDSTypography.paragraphM.copyWith(
                            fontWeight: TimDSFontWeights.medium,
                            color: context.timDSTheme.textDarker,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                    const TimDSSupply(),
                  ],
                ),
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }
}
