import 'package:flutter/material.dart';
import 'package:tim_ds/design_system/design_system.dart';

class CardMigracaoPage extends StatefulWidget {
  const CardMigracaoPage({super.key});

  @override
  State<CardMigracaoPage> createState() => _CardMigracaoPageState();
}

class _CardMigracaoPageState extends State<CardMigracaoPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: TimDSCardMigracao(
          type: TimDSCardMigracaoTypes.white,
          onTap: () {},
          title: 'title',
          onTooltipTap: () {},
          description: 'description',
          details: 'details',
          semanticsTooltip: 'tooltip',
        ),
      ),
    );
  }
}
