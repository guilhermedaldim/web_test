import 'package:flutter/material.dart';
import 'package:tim_ds/design_system/design_system.dart';

class InputFocusPage extends StatefulWidget {
  const InputFocusPage({super.key});

  @override
  State<InputFocusPage> createState() => _InputFocusPageState();
}

class _InputFocusPageState extends State<InputFocusPage> {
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
      appBar: const TimDSAppBar(title: 'TIM DS', type: TimDSAppBarTypes.blue),
      backgroundColor: context.timDSTheme.backgroundLighter,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          children: [
            TimDSInputForm(
              focusNode: focusNode,
              labelText: 'Input sem "onIconPress"',
              padding: const EdgeInsets.only(bottom: 4),
              type: TimDSInputFormTypes.black,
              hintText: 'DDD + número da TIM',
              controller: controller1,
              maxLength: 13,
              //icon: TimDSIcons.basic_eye,
              textInputAction: TextInputAction.next,
              /* onIconPress: () {
                focusNode.unfocus();
              }, */
              onEditingComplete: () {
                FocusScope.of(context).requestFocus(focusNode1);
              },
            ),
            const SizedBox(height: 8),
            TimDSInputForm(
              focusNode: focusNode1,
              labelText: 'Input sem "onIconPress"',
              padding: const EdgeInsets.only(bottom: 4),
              type: TimDSInputFormTypes.black,
              hintText: 'DDD + número da TIM',
              controller: controller2,
              maxLength: 13,
              //icon: TimDSIcons.basic_eye,
              textInputAction: TextInputAction.next,
              /* onIconPress: () {
                focusNode.unfocus();
              }, */
              onEditingComplete: () {
                FocusScope.of(context).requestFocus(focusNode2);
              },
            ),
            const SizedBox(height: 8),
            TimDSInputFixed(
              hintText: 'fixed 1',
              type: TimDSInputFixedTypes.black,
              controller: controller3,
              focusNode: focusNode2,
              textInputAction: TextInputAction.next,
              onEditingComplete: () {
                FocusScope.of(context).requestFocus(focusNode3);
              },
            ),
            const SizedBox(height: 8),
            TimDSInputFixed(
              hintText: 'fixed 2',
              type: TimDSInputFixedTypes.black,
              controller: controller4,
              focusNode: focusNode3,
              textInputAction: TextInputAction.next,
              onEditingComplete: () {
                FocusScope.of(context).requestFocus(focusNode);
              },
            ),
          ],
        ),
      ),
    );
  }
}
