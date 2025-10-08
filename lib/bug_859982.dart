import 'package:flutter/material.dart';
import 'package:tim_ds/design_system/design_system.dart';

class Bug859982Page extends StatefulWidget {
  const Bug859982Page({super.key});

  @override
  State<Bug859982Page> createState() => _Bug859982PageState();
}

class _Bug859982PageState extends State<Bug859982Page> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TimDSTopSheet(
              colorScheme: TimDSTopSheetColorSchemes.primary,
              type: TimDSTopSheetTypes.empty,
              onIconTap: () {},
              accessibilityControlBar: TimDSAccessibilityControlBar(
                title: 'Acessibilidade',
                type: TimDSAccessibilityControlBarTypes.white,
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
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 40.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const SizedBox(height: 82.0),
                    TimDSIcon(
                      TimDSIcons.check,
                      color: context.timDSTheme.textPositive,
                      size: 40.0,
                    ),
                    const SizedBox(height: 24.0),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: Text(
                        'Solicitação realizada com sucesso!',
                        textAlign: TextAlign.center,
                        style: TimDSTypography.headingXL.copyWith(
                          color: context.timDSTheme.textLighter,
                          fontWeight: TimDSFontWeights.medium,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8.0),
                    Text(
                      'Em até 24 horas processaremos sua solicitação e seu cadastro será atualizado.',
                      textAlign: TextAlign.center,
                      style: TimDSTypography.paragraphS.copyWith(
                        color: context.timDSTheme.textLighter,
                      ),
                    ),
                    const SizedBox(height: 32.0),
                  ],
                ),
              ),
            ),
            TimDSGenericSlot(
              type: TimDSGenericSlotTypes.white,
              padding: EdgeInsets.zero,
              contentPadding: const EdgeInsets.symmetric(
                vertical: 40.0,
                horizontal: 24.0,
              ),
              title: title('CEP'),
              subtitle: subtitle('22203-050'),
            ),
            TimDSGenericSlot(
              type: TimDSGenericSlotTypes.white,
              padding: EdgeInsets.zero,
              contentPadding: const EdgeInsets.symmetric(
                vertical: 40.0,
                horizontal: 24.0,
              ),
              title: title('CEP'),
              subtitle: subtitle('22203-050'),
            ),
            TimDSGenericSlot(
              type: TimDSGenericSlotTypes.white,
              padding: EdgeInsets.zero,
              contentPadding: const EdgeInsets.symmetric(
                vertical: 40.0,
                horizontal: 24.0,
              ),
              title: title('CEP'),
              subtitle: subtitle('22203-050'),
            ),
            TimDSGenericSlot(
              type: TimDSGenericSlotTypes.white,
              padding: EdgeInsets.zero,
              contentPadding: const EdgeInsets.symmetric(
                vertical: 40.0,
                horizontal: 24.0,
              ),
              title: title('CEP'),
              subtitle: subtitle('22203-050'),
            ),
            TimDSGenericSlot(
              type: TimDSGenericSlotTypes.white,
              padding: EdgeInsets.zero,
              contentPadding: const EdgeInsets.symmetric(
                vertical: 40.0,
                horizontal: 24.0,
              ),
              title: title('CEP'),
              subtitle: subtitle('22203-050'),
            ),
            TimDSGenericSlot(
              type: TimDSGenericSlotTypes.white,
              padding: EdgeInsets.zero,
              contentPadding: const EdgeInsets.symmetric(
                vertical: 40.0,
                horizontal: 24.0,
              ),
              title: title('CEP'),
              subtitle: subtitle('22203-050'),
            ),
            TimDSGenericSlot(
              type: TimDSGenericSlotTypes.white,
              padding: EdgeInsets.zero,
              contentPadding: const EdgeInsets.symmetric(
                vertical: 40.0,
                horizontal: 24.0,
              ),
              title: title('CEP'),
              subtitle: subtitle('22203-050'),
            ),
            TimDSGenericSlot(
              type: TimDSGenericSlotTypes.white,
              padding: EdgeInsets.zero,
              contentPadding: const EdgeInsets.symmetric(
                vertical: 40.0,
                horizontal: 24.0,
              ),
              title: title('CEP'),
              subtitle: subtitle('22203-050'),
            ),
            TimDSGenericSlot(
              type: TimDSGenericSlotTypes.white,
              padding: EdgeInsets.zero,
              contentPadding: const EdgeInsets.symmetric(
                vertical: 40.0,
                horizontal: 24.0,
              ),
              title: title('CEP'),
              subtitle: subtitle('22203-050'),
            ),
          ],
        ),
      ),
      bottomNavigationBar: TimDSBottomBarButtons(
        type: TimDSBottomBarButtonsTypes.white,
        simpleWidget: TimDSButtonPill(
          text: 'Voltar ao início',
          type: TimDSButtonPillTypes.outlineBlue,
          onPressed: () {},
        ),
      ),
    );
  }

  Text title(String title) {
    return Text(
      title,
      style: TimDSTypography.paragraphM.copyWith(
        color: context.timDSTheme.textDark,
      ),
    );
  }

  Text subtitle(String subtitle) {
    return Text(
      subtitle,
      style: TimDSTypography.paragraphM.copyWith(
        color: context.timDSTheme.textDarker,
        fontWeight: TimDSFontWeights.medium,
      ),
    );
  }
}
