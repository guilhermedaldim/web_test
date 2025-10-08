import 'package:flutter/material.dart';
import 'package:tim_ds/design_system/design_system.dart';
import 'package:web_test/secondary_firebase.dart';

class FirebaseAnalyticsPage extends StatefulWidget {
  const FirebaseAnalyticsPage({super.key});

  @override
  State<FirebaseAnalyticsPage> createState() => _FirebaseAnalyticsPageState();
}

class _FirebaseAnalyticsPageState extends State<FirebaseAnalyticsPage> {
  final String title = 'Firebase Analytics';

  @override
  void initState() {
    SecondaryFirebase.logSecondaryEvent();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TimDSAppBar(
        title: title,
        type: TimDSAppBarTypes.blue,
      ),
      backgroundColor: context.timDSTheme.backgroundLighter,
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: SingleChildScrollView(
          child: Column(
            spacing: 24.0,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TimDSButtonPill(
                text: title,
                type: TimDSButtonPillTypes.containedBlue,
                onPressed: () {},
              ),
              TimDSGenericSlot(
                type: TimDSGenericSlotTypes.white,
                padding: EdgeInsets.zero,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 24.0,
                  vertical: 40.0,
                ),
                title: Text(
                  title,
                  style: TimDSTypography.paragraphM.copyWith(
                    fontWeight: TimDSFontWeights.bold,
                  ),
                ),
              ),
              TimDSIconState(
                type: TimDSIconStateTypes.iconBorder,
                icon: TimDSIcons.t_icon_large,
              ),
              TimDSInputForm(
                labelText: title,
                type: TimDSInputFormTypes.black,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
