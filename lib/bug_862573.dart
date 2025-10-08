import 'package:flutter/material.dart';
import 'package:tim_ds/design_system/design_system.dart';

class Bug862573Page extends StatefulWidget {
  const Bug862573Page({super.key});

  @override
  State<Bug862573Page> createState() => _Bug862573PageState();
}

class _Bug862573PageState extends State<Bug862573Page> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: TimDSGenericSlot(
          type: TimDSGenericSlotTypes.white,
          padding: EdgeInsets.zero,
          contentPadding: const EdgeInsets.symmetric(
            vertical: 40.0,
            horizontal: 24.0,
          ),
          title: Text(
            'Chave PIX',
            style: TimDSTypography.paragraphM.copyWith(
              fontWeight: TimDSFontWeights.bold,
            ),
          ),
          subtitle: const Text(
            'Gerencia sua chave PIX e veja seu histórico de recebimentos',
            style: TimDSTypography.paragraphM,
          ),
          trailing: TimDSButtonPill(
            text: 'Gerenciar',
            type: TimDSButtonPillTypes.outlineBlue,
            onPressed: () {},
          ),
        ),
      ),
    );
  }
}
