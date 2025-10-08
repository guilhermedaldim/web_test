import 'package:flutter/material.dart';
import 'package:tim_ds/design_system/design_system.dart';

class CalendarPage extends StatefulWidget {
  const CalendarPage({super.key});

  @override
  State<CalendarPage> createState() => _CalendarPageState();
}

class _CalendarPageState extends State<CalendarPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const TimDSAppBar(
        type: TimDSAppBarTypes.white,
        title: 'Calendar',
      ),
      body: Container(
        color: context.timDSTheme.backgroundLighter,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 40.0),
          child: Center(
            child: TimDSCalendar(
              type: TimDSCalendarTypes.black,
              onDateTimeChanged: (value) {},
              typeCalendarSelectionMode: TimDSCalendarSelectionModeTypes.range,
              /* currentDate: DateTime(
                DateTime.now().year,
                DateTime.now().month,
                DateTime.now().day,
              ),
              startDate: DateTime(
                DateTime.now().year,
                DateTime.now().month,
                DateTime.now().day,
              ),
              endDate: DateTime(2024, 12, 31), */
              semanticsLabel: 'label calendar',
              semanticsLabelBackwardButton: 'anterior',
              semanticsLabelForwardButton: 'próximo',
              semanticsLabelTitle: 'title',
            ),
          ),
        ),
      ),
    );
  }
}
