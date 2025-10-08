import 'package:flutter/material.dart';
import 'package:tim_ds/design_system/design_system.dart';

class ButtonsPage extends StatefulWidget {
  const ButtonsPage({super.key});

  @override
  State<ButtonsPage> createState() => _ButtonsPageState();
}

class _ButtonsPageState extends State<ButtonsPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: TimDSHeaderMobile(
        tag: TimDSTag(
          text: '21 97929-4630',
          type: TimDSTagTypes.white,
          onPressed: () {},
        ),
        onIconPressed: () {},
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 128),
            TimDSCarouselSteps(
              schemas: TimDSCarouselStepsSchemas.adaptive,
              carouselSlideType: TimDSCarouselSlideTypes.blue,
              gap: 24,
              slideInternal: true,
              height: 249.0,
              items: [
                TimDSCarouselStepsChildren(
                  content: Container(
                    color: context.timDSTheme.backgroundPrimary,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24.0),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SingleChildScrollView(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const SizedBox(height: 24.0),
                                Text(
                                  'Olá Nathalia 👋 ',
                                  style: TimDSTypography.headingL.copyWith(
                                    color: context.timDSTheme.textLighter,
                                    fontWeight: TimDSFontWeights.light,
                                  ),
                                ),
                                const SizedBox(height: 16.0),
                                Text(
                                  'Navegue pelo novo MEU TIM e descubra tudo que preparamos para você.',
                                  style: TimDSTypography.paragraphL.copyWith(
                                    color: context.timDSTheme.textLighter,
                                    fontWeight: TimDSFontWeights.regular,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 24.0),
                          TimDSButtonPill(
                            text: 'Veja mais',
                            type: TimDSButtonPillTypes.outlineWhite,
                            onPressed: () {},
                          ),
                          const SizedBox(height: 24.0),
                        ],
                      ),
                    ),
                  ),
                ),
                TimDSCarouselStepsChildren(
                  content: Container(
                    color: context.timDSTheme.backgroundPrimary,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24.0),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SingleChildScrollView(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const SizedBox(height: 24.0),
                                Text(
                                  'Olá Nathalia 👋 ',
                                  style: TimDSTypography.headingL.copyWith(
                                    color: context.timDSTheme.textLighter,
                                    fontWeight: TimDSFontWeights.light,
                                  ),
                                ),
                                const SizedBox(height: 16.0),
                                Text(
                                  'Navegue pelo novo MEU TIM e descubra tudo que preparamos para você.',
                                  style: TimDSTypography.paragraphL.copyWith(
                                    color: context.timDSTheme.textLighter,
                                    fontWeight: TimDSFontWeights.regular,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 24.0),
                          TimDSButtonPill(
                            text: 'Veja mais',
                            type: TimDSButtonPillTypes.outlineWhite,
                            onPressed: () {},
                          ),
                          const SizedBox(height: 24.0),
                        ],
                      ),
                    ),
                  ),
                ),
                /* TimDSCarouselStepsChildren(
                  content: Container(
                    color: context.timDSTheme.backgroundPrimary,
                    height: 300.0,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24.0),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ConstrainedBox(
                            constraints: BoxConstraints.loose(
                              const Size(double.infinity, 172.0),
                            ),
                            child: SingleChildScrollView(
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const SizedBox(height: 24.0),
                                  Text(
                                    'Olá Rodrigo',
                                    style: TimDSTypography.headingL.copyWith(
                                      color: context.timDSTheme.textLighter,
                                    ),
                                  ),
                                  const SizedBox(height: 16.0),
                                  Text(
                                    'Gerencie o seu plano Familia atráves do app meu TIM',
                                    style: TimDSTypography.paragraphL.copyWith(
                                      color: context.timDSTheme.textLighter,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(height: 24.0),
                          TimDSButtonPill(
                            text: 'App meu Tim',
                            type: TimDSButtonPillTypes.outlineWhite,
                            onPressed: () {},
                          ),
                          const SizedBox(height: 24.0),
                        ],
                      ),
                    ),
                  ),
                ), */
              ],
            ),
          ],
        ),
      ),
    );
  }
}
