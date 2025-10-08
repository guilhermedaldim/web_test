import 'package:flutter/material.dart';
import 'package:tim_ds/design_system/design_system.dart';

class Bug862571Page extends StatefulWidget {
  const Bug862571Page({super.key});

  @override
  State<Bug862571Page> createState() => _Bug862571PageState();
}

class _Bug862571PageState extends State<Bug862571Page> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: TimDSAppBar(
        title: 'Detalhe do Serviço',
        type: TimDSAppBarTypes.transparent,
        onPressedLeading: () {},
        leading: true,
        accessibilityControlBar: TimDSAccessibilityControlBar(
          title: 'Acessibilidade',
          type: TimDSAccessibilityControlBarTypes.white,
          border: true,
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
      body: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              height: context.timDSHeight,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(
                    'assets/images/fundo_netflix.png',
                    fit: BoxFit.cover,
                  ),
                  Positioned(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        TimDSIconState(
                          type: TimDSIconStateTypes.image,
                          image: Image.asset('assets/images/prime_video.png'),
                        ),
                        const SizedBox(height: 24.0),
                        Text(
                          'Amazon',
                          style: TimDSTypography.displayXL.copyWith(
                            color: context.timDSTheme.textLighter,
                          ),
                        ),
                        const SizedBox(height: 16.0),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 80.0),
                          child: Text(
                            'Seu momento cinema com mais de 2 mil filmes',
                            textAlign: TextAlign.center,
                            style: TimDSTypography.paragraphM.copyWith(
                              color: context.timDSTheme.textLighter,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    left: 0,
                    child: Container(
                      decoration: BoxDecoration(
                        color: context.timDSTheme.backgroundLighter,
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(32.0),
                        ),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.end,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          TimDSButtonOverflow(
                            text: 'Conheça os benefícios',
                            type: TimDSButtonOverflowTypes.black,
                            onPressed: () {},
                          ),
                          const SizedBox(height: 24.0),
                          TimDSGenericSlot(
                            type: TimDSGenericSlotTypes.white,
                            padding: EdgeInsets.zero,
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 24.0,
                              vertical: 40.0,
                            ),
                            leading: TimDSIconState(
                              type: TimDSIconStateTypes.icon,
                              icon: TimDSIcons.smartphone,
                            ),
                            title: Text(
                              'Telas simultâneas',
                              style: TimDSTypography.paragraphM.copyWith(
                                fontWeight: TimDSFontWeights.medium,
                              ),
                            ),
                            subtitle: const Text(
                              'Até 4 telas para assistir ao mesmo tempo.',
                              style: TimDSTypography.paragraphM,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: TimDSBottomBarButtons(
        type: TimDSBottomBarButtonsTypes.white,
        // isVertical: context.timDSScale > 1.2,
        simpleWidget: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Max',
              style: TimDSTypography.paragraphM.copyWith(
                fontWeight: TimDSFontWeights.medium,
                color: context.timDSTheme.textDarker,
              ),
            ),
            Text(
              'R\$ 37,90/mêsassaasasasasasasasasa',
              style: TimDSTypography.paragraphS.copyWith(
                color: context.timDSTheme.textDark,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
        doubleWidget: TimDSButtonPill(
          text: 'Ir para o pagamento',
          type: TimDSButtonPillTypes.containedBlue,
          onPressed: () {},
        ),
      ),
    );
  }
}
