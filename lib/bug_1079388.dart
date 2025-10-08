import 'package:flutter/material.dart';
import 'package:tim_ds/design_system/design_system.dart';

class Bug1079388Page extends StatefulWidget {
  const Bug1079388Page({super.key});

  @override
  State<Bug1079388Page> createState() => _Bug1079388PageState();
}

class _Bug1079388PageState extends State<Bug1079388Page> {
  final controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        extendBody: true,
        appBar: TimDSAppBar(
          type: TimDSAppBarTypes.white,
          title: 'Detalhe do benefício',
          leading: true,
          onPressedLeading: () {},
        ),
        backgroundColor: context.timDSTheme.backgroundLighter,
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 52.0),
            child: /* Column(
              spacing: 24.0,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(height: 90.0),
                TimDSIconState(
                  type: TimDSIconStateTypes.image,
                  icon: TimDSIcons.tim,
                ),
                Text(
                  'Paramount',
                  style: TimDSTypography.headingXL,
                ),
                Text(
                  'hahuauhhushuashusauhsauhsahuasdasasdsaadsadsdasdasdsassadsdaasassaddsasddsahsusuahuahshusauhsauhsauhsahusauhasuhsauhashusuhauhasuhsauhasuhasasdsadasdasdasdasdasdasdasdasdasdsdasdasdaddasdasduhsauhsauhasdasdasdasdsdaasdasdasdasddasdsaddasdasdasdsadasdadadasdasdasdasdasdasashuashuasuhsauhuhsauhasuhashu',
                  style: TimDSTypography.paragraphL,
                )
              ],
            ), */
                Center(
              child: TimDSCalendar(
                type: TimDSCalendarTypes.black,
                typeCalendarSelectionMode:
                    TimDSCalendarSelectionModeTypes.range,
                onDateTimeChanged: (value) {
                  print(value);
                },
                currentDate: DateTime.now(),
                semanticsLabel: 'Calendar',
                semanticsLabelBackwardButton: 'Previous month',
                semanticsLabelForwardButton: 'Next month',
                semanticsLabelTitle: 'Change month',
              ),
            ),
          ),
        ),
        bottomNavigationBar: /* Column(
        mainAxisAlignment: MainAxisAlignment.end,
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            decoration: BoxDecoration(
              color: context.timDSTheme.backgroundLighter,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(40),
                topRight: Radius.circular(40),
              ),
            ),
            padding: EdgeInsets.only(bottom: 16.0),
            child: Center(
              child: TimDSButtonOverflow(
                text: 'Conheça os benefícios',
                type: TimDSButtonOverflowTypes.black,
                onPressed: () {},
              ),
            ),
          ),
          TimDSBottomBarButtons(
            type: TimDSBottomBarButtonsTypes.white,
            simpleWidget: TimDSGenericSlot(
              type: TimDSGenericSlotTypes.white,
              contentPadding: EdgeInsets.zero,
              bottomBorderColor: TimDSColors.transparent,
              title: Text(
                'Netflix Padrão com anúncios',
                style: TimDSTypography.paragraphM.copyWith(
                  fontWeight: TimDSFontWeights.bold,
                ),
              ),
            ),
            doubleWidget: TimDSButtonPill(
              text: 'Escolher benefício',
              type: TimDSButtonPillTypes.containedBlue,
              onPressed: () {},
            ),
          ),
        ],
      ), */
            TimDSChatInput(
          controller: controller,
          content: Text('content'),
          duration: '1:00',
          hintText: 'Digite aqui',
          onDeletePressed: () {},
          onPressed: () {},
          onPressedCamera: () {},
        ));
  }
}
