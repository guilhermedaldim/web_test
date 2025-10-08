import 'package:flutter/material.dart';
import 'package:tim_ds/design_system/design_system.dart';

class StoreCarrouselPage extends StatefulWidget {
  const StoreCarrouselPage({super.key});

  @override
  State<StoreCarrouselPage> createState() => _StoreCarrouselPageState();
}

class _StoreCarrouselPageState extends State<StoreCarrouselPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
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
          onLogoPressed: () {},
          hasNotification: true,
          tag: TimDSTag(
            text: '21 99999-1234',
            type: TimDSTagTypes.white,
            onPressed: () {},
          ),
        ),
        desktop: TimDSHeaderDesktop(
          logo: const TimDSIcon(TimDSIcons.logo_tim),
          tag: TimDSTag(
            text: '11 98104-0082',
            type: TimDSTagTypes.black,
            onPressed: () {},
          ),
          iconMenu: TimDSHeaderIconMenu(
            icon: TimDSIcons.menu,
            onTap: () {},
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
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 180.0),
            TimDSCarouselSteps(
              carouselSlideType: TimDSCarouselSlideTypes.white,
              //schemas: TimDSCarouselStepsSchemas.standard,
              gap: 24,
              viewportFraction: 0.9,
              padEnds: true,
              currentIndex: 1,
              autoPlay: true,
              items: [
                TimDSCarouselStepsChildren(
                  content: Padding(
                    padding: const EdgeInsets.only(right: 16.0),
                    child: TimDSCardMedia(
                      aspectRatio: TimDSCardMediaAspectRatio.fourByTwo,
                      image: const DecorationImage(
                        image: AssetImage(
                          'assets/images/fundo_homem.png',
                        ),
                        fit: BoxFit.cover,
                      ),
                      onTap: () {},
                      padding: const EdgeInsets.only(bottom: 24.0),
                      content: TimDSGenericSlot(
                        type: TimDSGenericSlotTypes.blue,
                        padding: const EdgeInsets.only(bottom: 16.0),
                        leading: TimDSIconState(
                          type: TimDSIconStateTypes.image,
                          image: Image.asset('assets/images/logo_hbo-max.png'),
                        ),
                        title: Text(
                          'Max item 1',
                          style: TimDSTypography.paragraphM.copyWith(
                            fontWeight: TimDSFontWeights.medium,
                          ),
                        ),
                        subtitle: const Text(
                          'R\$ 37,90/por mês',
                          style: TimDSTypography.paragraphXS,
                        ),
                        trailing: TimDSButtonPill(
                          text: 'Assinar',
                          type: TimDSButtonPillTypes.outlineWhite,
                          onPressed: () {},
                        ),
                        bottomBorderColor: TimDSColors.transparent,
                      ),
                    ),
                  ),
                ),
                TimDSCarouselStepsChildren(
                  content: Padding(
                    padding: const EdgeInsets.only(right: 16.0),
                    child: TimDSCardMedia(
                      aspectRatio: TimDSCardMediaAspectRatio.fourByTwo,
                      image: const DecorationImage(
                        image: AssetImage(
                          'assets/images/fundo_homem.png',
                        ),
                        fit: BoxFit.cover,
                      ),
                      onTap: () {},
                      padding: const EdgeInsets.only(bottom: 24.0),
                      content: TimDSGenericSlot(
                        type: TimDSGenericSlotTypes.blue,
                        padding: const EdgeInsets.only(bottom: 16.0),
                        leading: TimDSIconState(
                          type: TimDSIconStateTypes.image,
                          image: Image.asset('assets/images/logo_hbo-max.png'),
                        ),
                        title: Text(
                          'Max item 1',
                          style: TimDSTypography.paragraphM.copyWith(
                            fontWeight: TimDSFontWeights.medium,
                          ),
                        ),
                        subtitle: const Text(
                          'R\$ 37,90/por mês',
                          style: TimDSTypography.paragraphXS,
                        ),
                        trailing: TimDSButtonPill(
                          text: 'Assinar',
                          type: TimDSButtonPillTypes.outlineWhite,
                          onPressed: () {},
                        ),
                        bottomBorderColor: TimDSColors.transparent,
                      ),
                    ),
                  ),
                ),
                TimDSCarouselStepsChildren(
                  content: Padding(
                    padding: const EdgeInsets.only(right: 16.0),
                    child: TimDSCardMedia(
                      aspectRatio: TimDSCardMediaAspectRatio.fourByTwo,
                      image: const DecorationImage(
                        image: AssetImage(
                          'assets/images/fundo_homem.png',
                        ),
                        fit: BoxFit.cover,
                      ),
                      onTap: () {},
                      padding: const EdgeInsets.only(bottom: 24.0),
                      content: TimDSGenericSlot(
                        type: TimDSGenericSlotTypes.blue,
                        padding: const EdgeInsets.only(bottom: 16.0),
                        leading: TimDSIconState(
                          type: TimDSIconStateTypes.image,
                          image: Image.asset('assets/images/logo_hbo-max.png'),
                        ),
                        title: Text(
                          'Max item 1',
                          style: TimDSTypography.paragraphM.copyWith(
                            fontWeight: TimDSFontWeights.medium,
                          ),
                        ),
                        subtitle: const Text(
                          'R\$ 37,90/por mês',
                          style: TimDSTypography.paragraphXS,
                        ),
                        trailing: TimDSButtonPill(
                          text: 'Assinar',
                          type: TimDSButtonPillTypes.outlineWhite,
                          onPressed: () {},
                        ),
                        bottomBorderColor: TimDSColors.transparent,
                      ),
                    ),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
