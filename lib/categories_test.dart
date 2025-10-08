import 'package:flutter/material.dart';
import 'package:tim_ds/design_system/design_system.dart';

class CategoriesPage extends StatefulWidget {
  const CategoriesPage({super.key});

  @override
  State<CategoriesPage> createState() => _CategoriesPageState();
}

class _CategoriesPageState extends State<CategoriesPage> {
  String type = 'TimDSButtonPillTypes.containedBlue';
  bool checkboxValue = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const TimDSAppBar(
        title: 'Categories',
        type: TimDSAppBarTypes.white,
      ),
      /* appBar: TimDSHeader(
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
          tag: const TimDSTag(
            text: 'Lorem ipsum',
            iconRight: true,
            type: TimDSTagTypes.white,
            semanticsLabel: 'label tag',
          ),
          semanticsHeader: 'header',
          semanticsLogo: 'logo',
          semanticsMenu: 'semanticsMenu',
          // semanticsNotification: 'semanticsNotification',
        ),
        desktop: TimDSHeaderDesktop(
          semanticsLabel: 'label desktop',
          semanticsLogo: 'logo',
          // semanticsHeader: 'header desktop',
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
            //semanticsNotification: 'notification',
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
          // items: [
          //   TimDSHeaderDesktopChildrenClass(
          //     text: 'Link 1',
          //     onPressed: () {},
          //   ),
          //   TimDSHeaderDesktopChildrenClass(
          //     text: 'Link 2',
          //     onPressed: () {},
          //   ),
          //   TimDSHeaderDesktopChildrenClass(
          //     text: 'Link 2',
          //     onPressed: () {},
          //   ),
          // ],
        ),
      ), */
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 40.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            TimDSButtonCategories(
              icon: TimDSIcons.player_list_play,
              text: 'Mudar Plano TIM',
              type: TimDSButtonCategoriesTypes.black,
              onPressed: () {},
              semanticsLabel: 'Ir para a categoria videos e musicas',
            ),
            const SizedBox(width: 24.0),
            TimDSButtonCategories(
              icon: TimDSIcons.player_list_play,
              text: 'Videos e Musicas',
              type: TimDSButtonCategoriesTypes.black,
              onPressed: () {},
              semanticsLabel: 'Ir para a categoria videos e musicas',
            ),
            const SizedBox(width: 24.0),
            TimDSButtonCategories(
              icon: TimDSIcons.player_list_play,
              text: 'Contratar Ultra Fibra',
              type: TimDSButtonCategoriesTypes.black,
              onPressed: () {},
              semanticsLabel: 'Ir para a categoria videos e musicas',
            ),
          ],
        ),
      ),
      /* bottomNavigationBar: TimDSMenu(
        type: TimDSMenuTypes.white,
        semanticsLabel: 'label menu',
        items: [
          TimDSMenuItem(
            icon: TimDSIcons.note,
            title: 'Plano',
            count: 2,
            semanticsIconBadge: 'notification 2',
            semanticsLabel: 'label plano',
          ),
          TimDSMenuItem(
            icon: TimDSIcons.note,
            title: 'Extrato',
            hasNotification: true,
            semanticsIconBadge: 'alerta',
            semanticsLabel: 'label extrato',
          ),
          TimDSMenuItem(
            icon: TimDSIcons.note,
            title: 'Contas',
            semanticsLabel: 'label contas',
          ),
          TimDSMenuItem(
            icon: TimDSIcons.note,
            title: 'Store',
            semanticsLabel: 'label store',
          ),
        ],
        currentIndex: 0,
        withLine: true,
      ), */
    );
  }
}
