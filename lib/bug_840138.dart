import 'package:flutter/material.dart';
import 'package:tim_ds/design_system/design_system.dart';

class Bug840138Page extends StatefulWidget {
  const Bug840138Page({super.key});

  @override
  State<Bug840138Page> createState() => _Bug840138PageState();
}

class _Bug840138PageState extends State<Bug840138Page>
    with SingleTickerProviderStateMixin {
  late TabController controller;

  @override
  void initState() {
    controller = TabController(length: 4, vsync: this);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TimDSAppBar(
        title: 'Tab Bar Page',
        type: TimDSAppBarTypes.white,
        leading: true,
        onPressedLeading: () => Navigator.pop(context),
        semanticsLeading: 'Click no botão para voltar',
        bottom: TimDSTabBar(
          type: TimDSTabBarTypes.white,
          controller: controller,
          isScrollable: false,
          tabs: const [
            TimDSTab(
              title: 'Video e Música',
              semanticsLabel: 'Ir para a categoria "Video e Música"',
            ),
            TimDSTab(
                title: 'Produtividade',
                semanticsLabel: 'Ir para a categoria "Produtividade"'),
            TimDSTab(
                title: 'Saúde e Lifestyle',
                semanticsLabel: 'Ir para a categoria "Saúde e Lifestyle"'),
            TimDSTab(
                title: '5G e internet',
                semanticsLabel: 'Ir para a categoria "5G e internet"'),
          ],
        ),
      ),
    );
  }
}
