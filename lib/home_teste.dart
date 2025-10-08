import 'package:flutter/material.dart';
import 'package:tim_ds/design_system/design_system.dart';

class HomeTeste extends StatefulWidget {
  const HomeTeste({super.key});

  @override
  State<HomeTeste> createState() => _HomeTesteState();
}

class _HomeTesteState extends State<HomeTeste> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: TimDSLink(
              text: 'text',
              type: TimDSLinkTypes.blue,
              onPressed: () {},
              //semanticsLabel: 'link',
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: TimDSGenericSlot(
              type: TimDSGenericSlotTypes.white,
              title: const Text('Generic Slot'),
              semanticsLabel: 'semantics generic',
              onPressed: () {},
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: TimDSCardFaq(
              text: 'Configuração da conta',
              type: TimDSCardFaqTypes.iconLink,
              colorScheme: TimDSCardFaqColorSchemes.white,
              icon: TimDSIcons.basic_settings,
              semanticsLabel: 'semantics label',
              onPressed: () {},
              link: TimDSLink(
                text: 'Link',
                type: TimDSLinkTypes.blue,
                key: const Key('link'),
                onPressed: () {},
                semanticsLabel: 'semantics link card',
              ),
            ),
          ),
        ],
      ),
    );
  }
}
