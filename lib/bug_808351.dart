// ignore_for_file: avoid_print

import 'package:flutter/material.dart';
import 'package:tim_ds/design_system/design_system.dart';

class Bug8088351 extends StatefulWidget {
  const Bug8088351({super.key});

  @override
  State<Bug8088351> createState() => _Bug8088351State();
}

class _Bug8088351State extends State<Bug8088351> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TimDSHeader(
        mobile: TimDSHeaderMobile(
          accessibilityControlBar: TimDSAccessibilityControlBar(
            title: 'Acessibilidade',
            type: TimDSAccessibilityControlBarTypes.white,
            border: false,
            icons: [
              TimDSAccessibilityIconClass(
                icon: TimDSIcons.libras,
                semanticsIcon: 'icon libras',
                onPressed: () {},
              ),
              TimDSAccessibilityIconClass(
                icon: TimDSIcons.contrast,
                semanticsIcon: 'icon contrast',
                onPressed: () {},
              ),
              TimDSAccessibilityIconClass(
                icon: TimDSIcons.text_small,
                semanticsIcon: 'icon text_small',
                onPressed: () {},
              ),
              TimDSAccessibilityIconClass(
                icon: TimDSIcons.text_big,
                semanticsIcon: 'icon text_big',
                onPressed: () {},
              ),
            ],
          ),
          onLogoPressed: () {},
          onIconPressed: () => print('onIconPressed'),
          hasNotification: true,
          semanticsLogo: 'logo',
          semanticsMenu: 'semanticsMenu',
        ),
        desktop: TimDSHeaderDesktop(
          semanticsLabel: 'label desktop',
          semanticsLogo: 'logo',
          logo: const TimDSIcon(
            TimDSIcons.logo_tim,
          ),
          tag: TimDSTag(
            text: '11 98104-0082',
            type: TimDSTagTypes.black,
            semanticsLabel: 'label tag',
            onPressed: () {},
          ),
          iconMenu: TimDSHeaderIconMenu(
            icon: TimDSIcons.menu,
            onTap: () {},
            semanticsLabel: 'label menu',
            hasNotification: true,
          ),
          onPressedLogo: () {},
          accessibilityControlBar: TimDSAccessibilityControlBar(
            title: 'Acessibilidade',
            type: TimDSAccessibilityControlBarTypes.black,
            padding: EdgeInsets.zero,
            border: false,
            icons: [
              TimDSAccessibilityIconClass(
                icon: TimDSIcons.libras,
                semanticsIcon: 'icon libras',
                onPressed: () {},
              ),
              TimDSAccessibilityIconClass(
                icon: TimDSIcons.contrast,
                semanticsIcon: 'icon contrast',
                onPressed: () {},
              ),
              TimDSAccessibilityIconClass(
                icon: TimDSIcons.text_small,
                semanticsIcon: 'icon text_small',
                onPressed: () {},
              ),
              TimDSAccessibilityIconClass(
                icon: TimDSIcons.text_big,
                semanticsIcon: 'icon text_big',
                onPressed: () {},
              ),
            ],
          ),
        ),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Total de internet',
                  style: TimDSTypography.displayXL,
                ),
                const SizedBox(
                  height: 24.0,
                ),
                TimDSCardConsumo(
                  type: TimDSCardConsumoTypes.available,
                  state: TimDSCardConsumoState.balance,
                  current: '10GB consumidos',
                  total: 'de 380GB',
                  progressValue: 0.2,
                  progressIndicatorColor: context.timDSTheme.textPrimary,
                  semanticsProgress: '10GB consumidos ',
                  semanticsTextDetails: 'Ver detalhes de consumo',
                  semanticsTextInformation: 'semanticsTextInformation',
                  semanticsValueProgress: 'de 380GB',
                  onTapDetails: () => setState(() {}),
                ),
                const SizedBox(height: 32.0),
                Row(
                  children: [
                    TimDSCircleProgress(
                      type: TimDSCircleProgressTypes.letter,
                      colorScheme: TimDSCircleProgressColorScheme.black,
                      letter: 'F',
                      text: 'Fábia',
                      name: '100GB',
                      currentAmount: 0,
                      onPressed: () {
                        print('clique');
                      },
                    ),
                    TimDSCircleProgress(
                      type: TimDSCircleProgressTypes.letter,
                      colorScheme: TimDSCircleProgressColorScheme.black,
                      letter: 'L',
                      text: 'Luiza',
                      name: '10GB',
                      currentAmount: 0.5,
                      onPressed: () {
                        print('clique 1');
                      },
                    ),
                    TimDSCircleProgress(
                      type: TimDSCircleProgressTypes.icon,
                      image: Image.asset('assets/images/ifood.png'),
                      colorScheme: TimDSCircleProgressColorScheme.black,
                      letter: 'V',
                      text: 'Vânia',
                      name: '10GB',
                      currentAmount: 1,
                      /*  onPressed: () {
                        print('clique 2');
                      }, */
                    ),
                  ],
                ),
                const SizedBox(height: 32.0),
                TimDSGenericSlot(
                  type: TimDSGenericSlotTypes.white,
                  padding: EdgeInsets.zero,
                  contentPadding: const EdgeInsets.symmetric(
                    vertical: 40,
                    horizontal: 24.0,
                  ),
                  title: Text(
                    'Gerenciar internet',
                    style: TimDSTypography.paragraphM.copyWith(
                      fontWeight: TimDSFontWeights.medium,
                    ),
                  ),
                  leading: TimDSIconState(
                    type: TimDSIconStateTypes.iconBorder,
                    icon: TimDSIcons.basic_options,
                  ),
                  trailing: const TimDSIcon(TimDSIcons.arrow_chevron_right),
                  onPressed: () {},
                  semanticsLabel: 'Click para gerenciar sua internet',
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
