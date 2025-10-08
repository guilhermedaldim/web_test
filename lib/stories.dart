import 'dart:io';

import 'package:flutter/material.dart';
import 'package:tim_ds/design_system/design_system.dart';
import 'package:web_test/avatar_ai_test.dart';

extension on TimDSStoriesItemData {
  TimDSStoriesItemData copyWith({
    bool? unseen,
  }) {
    return TimDSStoriesItemData(
      onBeforeFlashForward: onBeforeFlashForward,
      image: image,
      unseen: unseen ?? this.unseen,
      title: title,
      tagText: tagText,
      content: content,
    );
  }
}

class StoriesPage extends StatefulWidget {
  const StoriesPage({super.key});

  @override
  State<StoriesPage> createState() => _StoriesPageState();
}

class _StoriesPageState extends State<StoriesPage> {
  List<ImageProvider> imagesBG = [
    Image.network(
            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQojXE4i3KG9nahFjujWg_42FreXxB_7jY_ew&s')
        .image,
    Image.network(
      'https://img.freepik.com/fotos-gratis/por-do-sol-da-misurina_181624-34793.jpg?semt=ais_hybrid',
    ).image,
    Image.network(
      'https://storage.googleapis.com/fc-freepik-pro-rev1-eu-static/ai-styles-landings/photo/people.jpg?h=1280',
    ).image,
    Image.network(
      'https://img.freepikaaaaa.com/fotos-premium/influenciador-de-pe-em-um-beco-urbano-olhando-diretamente-para-a-camera_964444-3248.jpg?ga=GA1.1.2050446405.1734026301',
    ).image,
    Image.network(
      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRxyqkbcN1_-aySWwmAVgmu8XkBkNWMGFUAHw&s',
    ).image,
    Image.network(
      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS_myk1M9LyGmYXgHo_ocq6_a75kuPYJe_AIw&s',
    ).image,
  ];

  List<ImageProvider> imagesPerfil = [
    Image.network(
      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ-p4pF6t2O-gmvXu4t7pRSiQOYJd71znG_pg&s',
    ).image,
    Image.network(
      'https://img.freepik.com/fotos-gratis/imagem-de-agua-gerada-por-ai_23-2150644440.jpg?t=st=1734026377~exp=1734029977~hmac=9a1051e100aa45c8a2eacf6b79f714c14d9b3a231f4075cfd3284ed629274929?ga=GA1.1.2050446405.1734026301',
    ).image,
    Image.network(
      'https://img.freepik.com/fotos-gratis/deliciosa-xicara-de-cafe-dentro-de-casa_23-2150691419.jpg?t=st=1734026377~exp=1734029977~hmac=50c4b351ec6a10478a4c11965f1ff35bdad598a1856c77f1ee2fc7089fd14db6?ga=GA1.1.2050446405.1734026301',
    ).image,
    Image.network(
      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQH2y7nIx9pJ-BC568dQtGDWEZ32RbduScvpw&s',
    ).image,
    Image.network(
      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRCdojPcC5DNDQF2MR0_0aDK3wSIqIMM-XFyQ&s',
    ).image,
    Image.network(
      'https://i.pinimg.com/474x/35/9c/ee/359ceecab8ba212d65b9a17e7a283137.jpg',
    ).image,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: TimDSHeader(
        mobile: TimDSHeaderMobile(
          onIconPressed: () {},
          onLogoPressed: () {},
        ),
        desktop: TimDSHeaderDesktop(
          logo: const TimDSIcon(
            TimDSIcons.logo_tim,
          ),
          tag: TimDSTag(
            text: '11 98104-0082',
            type: TimDSTagTypes.black,
            onPressed: () {},
          ),
          iconMenu: TimDSHeaderIconMenu(
            icon: TimDSIcons.menu,
            onTap: () {},
            hasNotification: true,
          ),
          onPressedLogo: () {},
          accessibilityControlBar: TimDSAccessibilityControlBar(
            title: 'Acessibilidade',
            type: TimDSAccessibilityControlBarTypes.black,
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
      backgroundColor: context.timDSTheme.backgroundLighter,
      body: Center(
        child: SizedBox(
          width: 632.0,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(height: 64),
                Material(
                  color: context.timDSTheme.backgroundPrimary,
                  shape: TimDSHeaderMobileBorder(),
                  child: TimDSCarouselSteps(
                    schemas: TimDSCarouselStepsSchemas.adaptive,
                    carouselSlideType: TimDSCarouselSlideTypes.blue,
                    gap: 24,
                    slideInternal: true,
                    height: 300,
                    items: [
                      TimDSCarouselStepsChildren(
                        content: Padding(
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
                                      style:
                                          TimDSTypography.paragraphL.copyWith(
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
                      TimDSCarouselStepsChildren(
                        content: Padding(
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
                                      style:
                                          TimDSTypography.paragraphL.copyWith(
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
                      TimDSCarouselStepsChildren(
                        content: Padding(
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
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      const SizedBox(height: 24.0),
                                      Text(
                                        'Olá Rodrigo',
                                        style:
                                            TimDSTypography.headingL.copyWith(
                                          color: context.timDSTheme.textLighter,
                                        ),
                                      ),
                                      const SizedBox(height: 16.0),
                                      Text(
                                        'Gerencie o seu plano Familia atráves do app meu TIM',
                                        style:
                                            TimDSTypography.paragraphL.copyWith(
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
                    ],
                  ),
                ),
                Center(
                  child: IconButton(
                    onPressed: () {},
                    icon: TimDSIcon(TimDSIcons.arrow_chevron_top),
                  ),
                ),
                Row(
                  spacing: 16,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    TimDSIconState(
                      type: TimDSIconStateTypes.image,
                      icon: TimDSIcons.tim,
                      onPressed: () {},
                    ),
                    TimDSIconState(
                      type: TimDSIconStateTypes.image,
                      image: Image.asset('assets/images/logo_hbo-max.png'),
                      onPressed: () {},
                    ),
                    TimDSIconState(
                      type: TimDSIconStateTypes.icon,
                      icon: TimDSIcons.t_icon_large,
                      onPressed: () {},
                    ),
                    TimDSIconState(
                      type: TimDSIconStateTypes.iconBorder,
                      icon: TimDSIcons.t_icon_large,
                      onPressed: () {},
                    ),
                    TimDSIconState(
                      type: TimDSIconStateTypes.avatar,
                      letter: 'L',
                      onPressed: () {},
                    ),
                    TimDSIconState(
                      type: TimDSIconStateTypes.avatar,
                      image: Image.asset('assets/images/logo_hbo-max.png'),
                      onPressed: () {},
                    ),
                  ],
                ),
                SizedBox(height: 24),
                Center(child: TimDSIcon(TimDSIcons.tim)),
                SizedBox(height: 24),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  child: SizedBox(
                    height: 104,
                    child: TimDSStoriesGroup(
                      horizontalPadding: 24,
                      semanticsLabel: 'lista de stories',
                      items: List.generate(15, (index) {
                        return TimDSStoriesItemData(
                          image: imagesPerfil[index % imagesPerfil.length],
                          unseen: index % 2 == 0,
                          content: List.generate(3, (contentIndex) {
                            return TimDSStorieContentData(
                              onTagging: () {
                                print('ON TAGGING $contentIndex');
                              },
                              type: TimDSStorieContentType.black,
                              schemas: TimDSStorieContentSchemas.overlay,
                              contentKit: TimDSStorieContentKit.fullImage,
                              //textButton: 'link $contentIndex',
                              onPressed: () => print('click $contentIndex'),
                              /* textImage: TimDSStorieContentKitTextImage(
                                title: 'Título $contentIndex do story $index',
                                subtitle:
                                    'Subtítulo $contentIndex do story $index',
                                type: TimDSStorieContentType.black,
                                image: Image.asset('assets/images/Image.png',
                                    fit: BoxFit.cover),
                              ), */
                              semanticsButton: 'semantics Button $contentIndex',
                              semanticsButtonClose:
                                  'semantics Button Close $contentIndex',
                              image: imagesBG[contentIndex % imagesBG.length],
                              imageText: TimDSStorieContentKitImageText(
                                type: TimDSStorieContentType.white,
                                iconState: TimDSIconState(
                                  type: TimDSIconStateTypes.image,
                                  icon: '',
                                ),
                                textOne: '',
                                textTwo: '',
                                textThree: '',
                              ),
                              opacity: 0.0,
                            );
                          }),
                          title: _getTextOrNullOnEmpy('Story $index'),
                        );
                      }),
                    ),
                  ),
                ),
                //const SizedBox(height: 24.0),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0),
                  child: const Text(
                    'Total de internet',
                    style: TimDSTypography.displayXL,
                  ),
                ),
                const SizedBox(height: 24.0),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0),
                  child: Semantics(
                    label: '50% consumidos',
                    button: true,
                    explicitChildNodes: true,
                    onTap: () {},
                    child: TimDSCardConsumo(
                      semanticsTextDetails: 'Texto 1',
                      semanticsProgress: 'Texto 2',
                      type: TimDSCardConsumoTypes.available,
                      state: TimDSCardConsumoState.consumed,
                      current: 'Texto 3',
                      total: 'Texto 4',
                      progressValue: 0.95,
                      progressIndicatorColor: null,
                      titleColor: null,
                      onTapDetails: () {
                        Navigator.push(context, MaterialPageRoute(
                          builder: (context) {
                            return AvatarAIPage();
                          },
                        ));
                      },
                      textButton: 'Texto 5',
                      textInformation: 'Texto 6',
                      onTapButton: () {},
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String? _getTextOrNullOnEmpy(String text) => text.isNotEmpty ? text : null;
}
