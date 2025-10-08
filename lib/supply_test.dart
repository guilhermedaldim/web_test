import 'package:flutter/material.dart';
import 'package:tim_ds/design_system/design_system.dart';

class SupplyPage extends StatefulWidget {
  const SupplyPage({super.key});

  @override
  State<SupplyPage> createState() => _SupplyPageState();
}

class _SupplyPageState extends State<SupplyPage> {
  TextEditingController controller = TextEditingController();
  bool disabled = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const TimDSAppBar(
        type: TimDSAppBarTypes.white,
        title: 'Supply',
      ),
      body: Container(
        color: context.timDSTheme.backgroundLighter,
        child: Center(
          child: TimDSSupply(
            ///disabled: disabled,
            initValue: 2,
            //disabledMinus: true,
            //disabledPlus: true,
            onChanged: (p0) {},
            controller: controller,
            semanticsCount: 'valor',
            semanticsIconMinus: 'diminuir',
            semanticsIconPlus: 'aumentar',
          ),
        ),
      ),
    );
  }
}
