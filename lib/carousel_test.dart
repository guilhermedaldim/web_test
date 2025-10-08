import 'package:flutter/material.dart';
import 'package:tim_ds/design_system/design_system.dart';

class CarouselPage extends StatefulWidget {
  const CarouselPage({super.key});

  @override
  State<CarouselPage> createState() => _CarouselPageState();
}

class _CarouselPageState extends State<CarouselPage> {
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
            //const SizedBox(height: 92.0),
            TimDSCarouselSteps(
              carouselSlideType: TimDSCarouselSlideTypes.blue,
              slideInternal: true,
              autoPlay: false,
              gap: 24,
              items: [
                TimDSCarouselStepsChildren(
                  content: TimDSCardMedia(
                    image: const DecorationImage(
                      image: AssetImage(
                        'assets/images/fundo_rainha.png',
                      ),
                      fit: BoxFit.cover,
                    ),
                    onTap: () {},
                    padding: const EdgeInsets.only(bottom: 40.0),
                    content: TimDSGenericSlot(
                      type: TimDSGenericSlotTypes.blue,
                      padding: EdgeInsets.zero,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 24.0,
                      ),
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
                TimDSCarouselStepsChildren(
                  content: TimDSCardMedia(
                    image: const DecorationImage(
                      image: AssetImage(
                        'assets/images/fundo_rainha.png',
                      ),
                      fit: BoxFit.cover,
                    ),
                    onTap: () {},
                    padding: const EdgeInsets.only(bottom: 40.0),
                    content: TimDSGenericSlot(
                      type: TimDSGenericSlotTypes.blue,
                      padding: EdgeInsets.zero,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 24.0,
                      ),
                      leading: TimDSIconState(
                        type: TimDSIconStateTypes.image,
                        image: Image.asset('assets/images/logo_hbo-max.png'),
                      ),
                      title: Text(
                        'Max item 2',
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
                TimDSCarouselStepsChildren(
                  content: TimDSCardMedia(
                    image: const DecorationImage(
                      image: AssetImage(
                        'assets/images/fundo_rainha.png',
                      ),
                      fit: BoxFit.cover,
                    ),
                    onTap: () {},
                    padding: const EdgeInsets.only(bottom: 40.0),
                    content: TimDSGenericSlot(
                      type: TimDSGenericSlotTypes.blue,
                      padding: EdgeInsets.zero,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 24.0,
                      ),
                      leading: TimDSIconState(
                        type: TimDSIconStateTypes.image,
                        image: Image.asset('assets/images/logo_hbo-max.png'),
                      ),
                      title: Text(
                        'Max item 3',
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
              ],
            ),
            const TimDSInputFixed(
              hintText: 'Pesquisar na TIM Store',
              type: TimDSInputFixedTypes.black,
              prefixIcon: TimDSIcons.search_right,
            ),
          ],
        ),
      ),
    );
  }
}
