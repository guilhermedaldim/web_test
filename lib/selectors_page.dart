import 'package:flutter/material.dart';
import 'package:tim_ds/design_system/design_system.dart';

class SelectorsPage extends StatefulWidget {
  const SelectorsPage({super.key});

  @override
  State<SelectorsPage> createState() => _SelectorsPageState();
}

class _SelectorsPageState extends State<SelectorsPage> {
  bool? checked = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const TimDSAppBar(
        title: 'Selectors',
        type: TimDSAppBarTypes.white,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: TimDSCheckbox(
              type: TimDSCheckboxTypes.black,
              check: checked!,
              onChanged: (p0) {
                setState(() {
                  checked = p0;
                });
              },
            ),
          )
        ],
      ),
    );
  }
}
