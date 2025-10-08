import 'package:flutter/material.dart';
import 'package:tim_ds/design_system/design_system.dart';

class ButtonsPage1 extends StatefulWidget {
  const ButtonsPage1({super.key});

  @override
  State<ButtonsPage1> createState() => _ButtonsPage1State();
}

class _ButtonsPage1State extends State<ButtonsPage1> {
  bool image = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: TimDSHeader(
        desktop: TimDSHeaderDesktop(
          logo: const TimDSIcon(TimDSIcons.logo_tim),
          tag: TimDSTag(
            text: '21 979294630',
            type: TimDSTagTypes.black,
            onPressed: () {},
            iconRight: true,
          ),
          iconMenu: TimDSHeaderIconMenu(
            icon: TimDSIcons.menu,
            hasNotification: false,
            onTap: () {},
          ),
          items: [
            TimDSHeaderDesktopChildrenClass(
              text: 'Lorem ipsum',
              onPressed: () {},
            ),
            TimDSHeaderDesktopChildrenClass(
              text: 'Lorem ipsum',
              onPressed: () {},
            ),
            TimDSHeaderDesktopChildrenClass(
              text: 'Lorem ipsum',
              onPressed: () {},
            ),
          ],
          onPressedLogo: () {},
          shadow: false,
          accessibilityControlBar: null,
        ),
        mobile: TimDSHeaderMobile(
          tag: TimDSTag(
            text: '21 979294630',
            type: TimDSTagTypes.white,
            iconRight: true,
            onPressed: () {},
          ),
          onIconPressed: () {},
          onLogoPressed: () {},
          hasNotification: false,
          accessibilityControlBar: null,
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(
              height: 118.0,
            ),
            Container(
              color: context.timDSTheme.backgroundPrimary,
              constraints: BoxConstraints(minHeight: 200.0),
              width: double.maxFinite,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 24.0),
                    Text(
                      'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.',
                      style: TimDSTypography.paragraphM.copyWith(
                        color: context.timDSTheme.textLighter,
                      ),
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 24.0),
                    TimDSButtonPill(
                      text: "Resgatar beneficio",
                      type: TimDSButtonPillTypes.containedWhite,
                      onPressed: () {},
                    ),
                    const SizedBox(height: 24.0),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /* TimDSIconState(
                      type: image
                          ? TimDSIconStateTypes.image
                          : TimDSIconStateTypes.icon,
                      image: Image.network(
                        'https://tim.com.br/sites/default/files/catalogo/timmusic/icone_@2x.png',
                        errorBuilder: (context, error, stackTrace) {
                          return TimDSIcon(
                            TimDSIcons.t_icon_small,
                            //color: context.theme.textLighter,
                          );
                        },
                      ),
                      icon: TimDSIcons.getIconByString('t_icon_small'),
                    ),
                    const SizedBox(height: 24.0),
                    TimDSIconState(
                      type: TimDSIconStateTypes.icon,
                      icon: TimDSIcons.getIconByString('games'),
                    ), */
                    const SizedBox(height: 24.0),
                    /* Text(
                      'Total de internet',
                      style: TimDSTypography.paragraphM.copyWith(
                        color: context.timDSTheme.textDarker,
                      ),
                    ), */
                    const SizedBox(height: 24.0),
                    /* TimDSCardConsumo(
                      type: TimDSCardConsumoTypes.available,
                      state: TimDSCardConsumoState.consumed,
                      current: '10.5GB consumidos',
                      total: 'de 265,4 disponiveis',
                      progressValue: 1,
                      onTapDetails: () {},
                    ), */
                    const SizedBox(height: 24.0),
                    /*  TimDSGenericSlot(
                      type: TimDSGenericSlotTypes.blue,
                      leading: Container(
                        height: 48.0,
                        width: 48.0,
                        decoration: BoxDecoration(
                          color: context.timDSTheme.textMediumLight,
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: Text(
                            'D',
                            style: TimDSTypography.paragraphM.copyWith(
                              color: context.timDSTheme.textDark,
                            ),
                          ),
                        ),
                      ),
                      title: Text(
                        '(21) 95901-9472',
                        style: TimDSTypography.paragraphM.copyWith(
                          color: context.timDSTheme.textDark,
                        ),
                      ),
                      trailing: TimDSLink(
                        text: 'Editar',
                        type: TimDSLinkTypes.blue,
                        onPressed: () {},
                      ),
                    ), */
                    Row(
                      children: [
                        Text(
                          'Limite de internet 5,0',
                          style: TimDSTypography.paragraphM.copyWith(
                            color: context.timDSTheme.textDark,
                          ),
                        ),
                        SizedBox(width: 16.0),
                        Flexible(
                          child: TimDSLink(
                            text: 'Gerenciar internet',
                            type: TimDSLinkTypes.blue,
                            onPressed: () {},
                          ),
                        ),
                      ],
                    ),
                    TimDSGenericSlot(
                      type: TimDSGenericSlotTypes.blue,
                      title: Text(
                        'Limite de internet 5,0',
                        style: TimDSTypography.paragraphM.copyWith(
                          color: context.timDSTheme.textDark,
                        ),
                      ),
                      trailing: TimDSLink(
                        text: 'Gerenciar internet',
                        type: TimDSLinkTypes.blue,
                        onPressed: () {},
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
