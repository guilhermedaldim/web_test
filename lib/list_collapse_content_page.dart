import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:tim_ds/design_system/design_system.dart';

class ListCollapseContentPage extends StatefulWidget {
  const ListCollapseContentPage({super.key});

  @override
  State<ListCollapseContentPage> createState() =>
      _ListCollapseContentPageState();
}

class _ListCollapseContentPageState extends State<ListCollapseContentPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            TimDSCollapseContentList(
              title:
                  'Lorem ipsum dolor sit amet consectetur adipiscing elit. Lorem ipsum dolor sit amet consectetur adipiscing elit. hashuahsahshashashuashuashashuashuashuashauhshuashuashuasuhashuashuashuashahs',
              subTitle:
                  'Lorem ipsum dolor sit amet consectetur adipiscing elit. Lorem ipsum dolor sit amet consectetur adipiscing elit. asadsdasdsaasdadsasdasdadssdsaasdsadasddsadasadsdasdsdasdsadsaadsdasdsadsadsa',
              initiallyExpanded: false,
              borderTop: true,
              leading: const TimDSIcon(TimDSIcons.arrow_top_right),
              collapseContentChildrenClass: [
                TimDSCollapseContentListChildrenClass(
                  text:
                      'Lorem ipsum dolor sit amet consectetur adipiscing elit. Lorem ipsum dolor sit amet consectetur adipiscing elit.',
                  link: TimDSLink(
                    text: 'Link',
                    type: TimDSLinkTypes.blue,
                    onPressed: () {},
                  ),
                ),
              ],
            ),
            const SizedBox(
              height: 20,
            ),
            Center(
              child: RichText(
                text: TextSpan(
                  style: TimDSTypography.paragraphM.copyWith(
                    color: context.timDSTheme.textDark,
                  ),
                  text:
                      'Algumas regiões mais remotas em todo Brasol podem ter a cobertura parcial TIM até o momento. Você pode ',
                  children: [
                    TextSpan(
                      text: 'acessar nosso mapa de cobertura clicando aqui.',
                      style: TimDSTypography.paragraphM.copyWith(
                        color: TimDSColors.primaryBlueSky,
                      ),
                      recognizer: TapGestureRecognizer()
                        // ignore: avoid_print
                        ..onTap = () => print('Tap Here onTap'),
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
