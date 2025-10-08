import 'package:flutter/material.dart';
import 'package:tim_ds/design_system/design_system.dart';

class GenericSlotTest extends StatefulWidget {
  const GenericSlotTest({super.key});

  @override
  State<GenericSlotTest> createState() => _GenericSlotTestState();
}

class _GenericSlotTestState extends State<GenericSlotTest> {
  final items = ['Item 1', 'Item 2', 'Item 3'];
  String _clicked = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 500),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 100),
                ...List.generate(
                  items.length,
                  (index) {
                    final itemMenu = items[index];

                    return TimDSGenericSlot(
                      padding: EdgeInsets.zero,
                      contentPadding: const EdgeInsets.symmetric(
                        vertical: 40,
                        horizontal: 24,
                      ),
                      title: Text(
                        itemMenu,
                        style: TimDSTypography.paragraphM,
                      ),
                      //semanticsLabel: itemMenu,
                      onPressed: () =>
                          setState(() => _clicked = 'clicou em $itemMenu'),
                      type: TimDSGenericSlotTypes.white,
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          TimDSIcon(
                            TimDSIcons.arrow_chevron_right,
                            color: context.timDSTheme.actionFillEnabledDarker,
                            size: 24,
                          ),
                        ],
                      ),
                      /*  TimDSLink(
                        text: 'Link',
                        type: TimDSLinkTypes.getByString(''),
                        key: const Key('link'),
                        onPressed: () {},
                        semanticsLabel: 'semantics link',
                      ),*/
                    );
                  },
                ),
                const SizedBox(height: 20),
                Text(
                  _clicked,
                  style: TimDSTypography.paragraphL,
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
