import 'package:flutter/material.dart';
import 'package:tim_ds/design_system/design_system.dart';

class HomeCarrousel extends StatefulWidget {
  const HomeCarrousel({super.key});

  @override
  State<HomeCarrousel> createState() => _HomeCarrouselState();
}

class _HomeCarrouselState extends State<HomeCarrousel> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      appBar: TimDSHeader(
        mobile: TimDSHeaderMobile(
          onIconPressed: () {},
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
          hasNotification: true,
          semanticsHeader: 'header',
          semanticsLogo: 'logo',
          semanticsMenu: 'menu',
          semanticsNotification: 'notification',
        ),
        desktop: TimDSHeaderDesktop(
          semanticsLabel: 'label desktop',
          semanticsLogo: 'logo',
          //semanticsHeader: 'header desktop',
          logo: const TimDSIcon(
            TimDSIcons.logo_tim,
          ),
          tag: TimDSTag(
            text: '11 98104-0082',
            type: TimDSTagTypes.black,
            onPressed: () {},
            semanticsLabel: 'label tag',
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
          items: [
            TimDSHeaderDesktopChildrenClass(
              text: 'Link 1',
              onPressed: () {},
            ),
            TimDSHeaderDesktopChildrenClass(
              text: 'Link 2',
              onPressed: () {},
            ),
            TimDSHeaderDesktopChildrenClass(
              text: 'Link 2',
              onPressed: () {},
            ),
          ],
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: /* TimDSButtonPill(
            text: 'Abrir BottomSheet',
            type: TimDSButtonPillTypes.containedWhite,
            onPressed: () => showModalBottomSheet(
              context: context,
              barrierColor: context.timDSTheme.surfaceFillDarker70,
              isScrollControlled: true,
              backgroundColor: TimDSColors.transparent,
              clipBehavior: Clip.hardEdge,
              enableDrag: false,
              shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(44),
                ),
              ),
              useSafeArea: true,
              builder: (context) => PointerInterceptor(
                child: TimDSBottomSheet(
                  type: TimDSBottomSheetTypes.close,
                  onIconTap: () => Navigator.pop(context),
                  maxHeight: double.infinity,
                  child: 
                ),
              ),
            ),
          ), */
              Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TimDSCarouselSteps(
                hideCarouselSlide: false,
                carouselSlideType: TimDSCarouselSlideTypes.white,
                autoPlay: false,
                schemas: TimDSCarouselStepsSchemas
                    .adaptive, //Equipe de UX deve definir o schemas na jornada
                height:
                    242.0, //Equipe de UX deve aplicar o valor da altura na jornada
                items: [
                  TimDSCarouselStepsChildren(
                    key: UniqueKey(),
                    content: Padding(
                      padding: const EdgeInsets.only(
                        top: 24.0,
                        left: 24.0,
                        right: 24.0,
                      ),
                      child: SingleChildScrollView(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            TimDSIconState(
                              type: TimDSIconStateTypes.iconBorder,
                              icon: TimDSIcons.number_1,
                            ),
                            const SizedBox(height: 24),
                            Text(
                              'Interferências no sinal',
                              textAlign: TextAlign.center,
                              style: TimDSTypography.paragraphM.copyWith(
                                fontWeight: TimDSFontWeights.medium,
                                color: context.timDSTheme.textDarker,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Paredes, espelhos, aquários e dispositivos eletrônicos, que geram sinal de rádio podem interferir na conexão.',
                              textAlign: TextAlign.center,
                              style: TimDSTypography.paragraphM.copyWith(
                                color: context.timDSTheme.textDark,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  TimDSCarouselStepsChildren(
                    key: UniqueKey(),
                    content: Padding(
                      padding: const EdgeInsets.only(
                        top: 24.0,
                        left: 24.0,
                        right: 24.0,
                      ),
                      child: SingleChildScrollView(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            TimDSIconState(
                              type: TimDSIconStateTypes.iconBorder,
                              icon: TimDSIcons.number_2,
                            ),
                            const SizedBox(height: 24),
                            Text(
                              'Deixe os equipamentos próximos ao modem',
                              textAlign: TextAlign.center,
                              style: TimDSTypography.paragraphM.copyWith(
                                fontWeight: TimDSFontWeights.medium,
                                color: context.timDSTheme.textDarker,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'A distância pode prejudicar a intensidade do Wi-Fi. Evite mover o modem e tenha cuidado ao limpar.',
                              textAlign: TextAlign.center,
                              style: TimDSTypography.paragraphM.copyWith(
                                color: context.timDSTheme.textDark,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  TimDSCarouselStepsChildren(
                    key: UniqueKey(),
                    content: Padding(
                      padding: const EdgeInsets.only(
                        top: 24.0,
                        left: 24.0,
                        right: 24.0,
                      ),
                      child: SingleChildScrollView(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            TimDSIconState(
                              type: TimDSIconStateTypes.iconBorder,
                              icon: TimDSIcons.number_3,
                            ),
                            const SizedBox(height: 24),
                            Text(
                              'Para locais mais distantes, use o repetidor de sinal para ajudar',
                              textAlign: TextAlign.center,
                              style: TimDSTypography.paragraphM.copyWith(
                                fontWeight: TimDSFontWeights.medium,
                                color: context.timDSTheme.textDarker,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Compre em uma loja de eletrônicos e, para instalar, entre em contato com um técnico particular.',
                              textAlign: TextAlign.center,
                              style: TimDSTypography.paragraphM.copyWith(
                                color: context.timDSTheme.textDark,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  TimDSCarouselStepsChildren(
                    key: UniqueKey(),
                    content: Padding(
                      padding: const EdgeInsets.only(
                        top: 24.0,
                        left: 24.0,
                        right: 24.0,
                      ),
                      child: SingleChildScrollView(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            TimDSIconState(
                              type: TimDSIconStateTypes.iconBorder,
                              icon: TimDSIcons.number_4,
                            ),
                            const SizedBox(height: 24),
                            Text(
                              'Avalie o uso da internet na sua casa',
                              textAlign: TextAlign.center,
                              style: TimDSTypography.paragraphM.copyWith(
                                fontWeight: TimDSFontWeights.medium,
                                color: context.timDSTheme.textDarker,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Baixar muitos arquivos e assistir vídeos simultaneamente na web pode consumir a capacidade da internet.',
                              textAlign: TextAlign.center,
                              style: TimDSTypography.paragraphM.copyWith(
                                color: context.timDSTheme.textDark,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  // TimDSCarouselStepsChildren(
                  //   content: Center(
                  //     child: Padding(
                  //       padding: const EdgeInsets.only(top: 20.0),
                  //       child: TimDSCardMedia(
                  //         aspectRatio:
                  //             TimDSCardMediaAspectRatio.fourByThree,
                  //         content: const Column(
                  //           crossAxisAlignment:
                  //               CrossAxisAlignment.start,
                  //           children: [
                  //             Text("Netflix"),
                  //             Text("As melhores séries"),
                  //           ],
                  //         ),
                  //         icon: TimDSIconState(
                  //           type: TimDSIconStateTypes.image,
                  //           image: const Image(
                  //             image: NetworkImage(
                  //               'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQJAt2HLg0Bc5F6zQSmx_ZFuLijx_Sm-0L7IR2ET2o&s',
                  //             ),
                  //           ),
                  //         ),
                  //         onTap: () {},
                  //         image: const DecorationImage(
                  //           image: AssetImage(
                  //               'assets/images/bg_card_media.png'),
                  //           fit: BoxFit.cover,
                  //         ),
                  //       ),
                  //     ),
                  //   ),
                  // ),
                ],
              ),
              const SizedBox(
                height: 24.0,
              ),
            ],
          ),
        ),
      ),
      //bottomNavigationBar: const BottomMenu(),
      extendBodyBehindAppBar: false,
    );
  }

  double heigth() {
    switch (context.timDSScale) {
      case > 1 && < 1.15:
        return 242.0;
      case > 1.15 && < 1.25:
        return 256.0;
      case > 1.25 && < 1.36:
        return 270.0;
      case > 1.36 && < 1.65:
        return 340.0;
      case > 1.65:
        return 408.0;
      default:
        return 224.0;
    }
  }
}

TimDSAccessibilityControlBar buildAccessibilityControlBar() {
  return TimDSAccessibilityControlBar(
    title: 'Acessibilidade',
    type: TimDSAccessibilityControlBarTypes.black,
    icons: [
      TimDSAccessibilityIconClass(
          icon: TimDSIcons.libras,
          semanticsIcon: 'Saiba mais sobre acessar em libras',
          onPressed: () {}),
      TimDSAccessibilityIconClass(
          icon: TimDSIcons.contrast,
          semanticsIcon: 'Ative aqui o altocontraste',
          onPressed: () {}),
      TimDSAccessibilityIconClass(
          icon: TimDSIcons.text_small,
          semanticsIcon: 'Diminua aqui os textos',
          onPressed: () {}),
      TimDSAccessibilityIconClass(
          icon: TimDSIcons.text_big,
          semanticsIcon: 'Aumente aqui os textos',
          onPressed: () {}),
    ],
  );
}

class BottomMenu extends StatelessWidget {
  const BottomMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Navegação pelas funcionalidades do app',
      focusable: true,
      child: TimDSMenu(
        type: TimDSMenuTypes.white,
        items: [
          TimDSMenuItem(
              icon: TimDSIcons.getIconByString('grid-apps'), title: 'Plano'),
          TimDSMenuItem(
              icon: TimDSIcons.getIconByString('fatura_conta'),
              title: 'Contas'),
        ],
        currentIndex: 0,
        withLine: true,
        onTap: (_) {},
      ),
    );
  }
}
