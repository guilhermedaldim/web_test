import 'package:flutter/material.dart';
import 'package:tim_ds/design_system/design_system.dart';

class HeaderTeste extends StatefulWidget {
  const HeaderTeste({super.key});

  @override
  State<HeaderTeste> createState() => _HeaderTesteState();
}

class _HeaderTesteState extends State<HeaderTeste> {
  final FocusNode _menuFocus = FocusNode();

  @override
  void dispose() {
    _menuFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TimDSHeader(
        desktop: TimDSHeaderDesktop(
          logo: const TimDSIcon(TimDSIcons.logo_tim),
          semanticsLogo: 'Logo TIM',
          semanticsLabel: 'Área de navegação',
          focusIconMenu: _menuFocus,
          tag: const TimDSTag(
            type: TimDSTagTypes.black,
            text: '999999',
            semanticsLabel: 'Seu número',
          ),
          iconMenu: const TimDSHeaderIconMenu(
            icon: TimDSIcons.menu,
            semanticsLabel: 'Acesso ao perfil, configurações e sair',
          ),
          accessibilityControlBar: _buildTimDSAccessibilityControlBar(
            context: context,
          ),
          onPressedLogo: () {},
        ),
        mobile: TimDSHeaderMobile(
          accessibilityControlBar: _buildTimDSAccessibilityControlBar(
            context: context,
            border: true,
            blackText: false,
          ),
          semanticsHeader: 'Área de navegação',
          semanticsLogo: 'Logo TIM',
          semanticsMenu: 'Acesso ao perfil, configurações e sair',
          focusIconMenu: _menuFocus,
          onIconPressed: () {},
          tag: const TimDSTag(
            type: TimDSTagTypes.white,
            text: '999999',
            semanticsLabel: 'Seu número',
          ),
          onLogoPressed: () {},
        ),
      ),
      body: Center(
        child: Text(
          'Body',
          style: TimDSTypography.display3XL.copyWith(
            fontWeight: TimDSFontWeights.medium,
          ),
        ),
      ),
    );
  }

  TimDSAccessibilityControlBar _buildTimDSAccessibilityControlBar({
    required BuildContext context,
    bool border = false,
    bool blackText = true,
  }) {
    return TimDSAccessibilityControlBar(
      title: 'Acessibilidade',
      border: border,
      padding: context.timDSIsMobile
          ? const EdgeInsets.only(left: 24, right: 16)
          : EdgeInsets.zero,
      type: blackText
          ? TimDSAccessibilityControlBarTypes.black
          : TimDSAccessibilityControlBarTypes.white,
      icons: [
        TimDSAccessibilityIconClass(
          icon: TimDSIcons.libras,
          semanticsIcon: 'Saiba mais sobre acessar em libras',
          onPressed: () {},
        ),
        TimDSAccessibilityIconClass(
          icon: TimDSIcons.contrast,
          semanticsIcon: 'Ative aqui o altocontraste',
          onPressed: () {},
        ),
        TimDSAccessibilityIconClass(
          icon: TimDSIcons.text_small,
          semanticsIcon: 'Diminua aqui os textos',
          onPressed: () {},
        ),
        TimDSAccessibilityIconClass(
          icon: TimDSIcons.text_big,
          semanticsIcon: 'Aumente aqui os textos',
          onPressed: () {},
        ),
      ],
    );
  }
}
