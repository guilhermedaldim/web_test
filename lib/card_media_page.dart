import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:tim_ds/design_system/design_system.dart';

class CardMediaPage extends StatefulWidget {
  const CardMediaPage({super.key});

  @override
  State<CardMediaPage> createState() => _CardMediaPageState();
}

class _CardMediaPageState extends State<CardMediaPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const TimDSAppBar(title: 'TIM DS', type: TimDSAppBarTypes.blue),
      backgroundColor: context.timDSTheme.backgroundLighter,
      body: Center(
        child: TimDSCardMedia(
          aspectRatio: TimDSCardMediaAspectRatio.fourByThree,
          image: const DecorationImage(
            image: AssetImage('assets/images/tim_ds.png'),
            fit: BoxFit.cover,
          ),
          button: TimDSButtonPill(
            text: 'lorem ipsum',
            onPressed: () {
              if (kDebugMode) {
                print('click butao');
              }
            },
            type: TimDSButtonPillTypes.containedBlue,
          ),
          onTap: () {
            if (kDebugMode) {
              print('click card');
            }
          },
          content: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Lorem ipsum',
                style: TimDSTypography.paragraphL.copyWith(
                  color: context.timDSTheme.textLighter,
                ),
                overflow: TextOverflow.ellipsis,
              ),
              Text(
                'Lorem ipsum',
                style: TimDSTypography.paragraphS.copyWith(
                  color: context.timDSTheme.textLighter,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              Text(
                'Lorem ipsum',
                style: TimDSTypography.paragraphS.copyWith(
                  color: context.timDSTheme.textLighter,
                ),
                overflow: TextOverflow.ellipsis,
              )
            ],
          ),
        ),
      ),
    );
  }
}
