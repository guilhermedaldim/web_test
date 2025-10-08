import 'package:flutter/material.dart';
import 'package:tim_ds/design_system/design_system.dart';

class HeaderMobileCompactPage extends StatelessWidget {
  const HeaderMobileCompactPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TimDSHeaderMobile.compact(
        title: 'Olá, Cliente 👋',
        subtitle: '21 99887-7665',
        onLogoPressed: () {},
        accessibilityControlBar: TimDSAccessibilityControlBar(
          title: 'Acessibilidade',
          type: TimDSAccessibilityControlBarTypes.white,
          icons: [
            TimDSAccessibilityIconClass(
              icon: TimDSIcons.libras,
              onPressed: () {},
            ),
            TimDSAccessibilityIconClass(
              icon: TimDSIcons.contrast,
              onPressed: () {},
            ),
            TimDSAccessibilityIconClass(
              icon: TimDSIcons.text_small,
              onPressed: () {},
            ),
            TimDSAccessibilityIconClass(
              icon: TimDSIcons.text_big,
              onPressed: () {},
            ),
          ],
        ),
        semanticsHeader: 'semantics_header',
        semanticsSubtitle: 'semantics_subtitle',
        semanticsLogo: 'semantics_logo',
        semanticsTitle: 'semantics_title',
      ),
    );
  }
}
