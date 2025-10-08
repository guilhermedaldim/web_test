import 'package:flutter/material.dart';
import 'package:tim_ds/design_system/design_system.dart';

class BottomBarTest extends StatefulWidget {
  const BottomBarTest({super.key});

  @override
  State<BottomBarTest> createState() => _BottomBarTestState();
}

class _BottomBarTestState extends State<BottomBarTest> {
  bool _checked = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      /* body: Center(
        child: Padding(
          padding: const EdgeInsets.all(0.0),
          child: Column(
            children: [
              TimDSButtonOverflow(
                text: '',
                type: TimDSButtonOverflowTypes.black,
                onPressed: () {},
                semanticsLabel: 'overflow',
              ),
              const SizedBox(height: 24.0),
              TimDSCardConsumo(
                semanticsTextDetails: 'Ver detalhes de consumo',
                semanticsTextInformation: 'Total de internet',
                semanticsValueProgress: 'de 10gb disponíveis',
                type: TimDSCardConsumoTypes.available,
                state: TimDSCardConsumoState.balance,
                current: '2 gb',
                total: '10 gb',
                progressValue: 0.2,
                progressIndicatorColor: context.timDSTheme.textPrimary,
                semanticsProgress: '20% disponível',
                onTapDetails: () => setState(() {}),
              ),
              const SizedBox(height: 24.0),
            ],
          ),
        ),
      ), */
      bottomNavigationBar: /* TimDSBottomBarButtons(
        type: TimDSBottomBarButtonsTypes.white,
        //isVertical: context.timDSIsWeb && context.timDSWidth <= 370,
        simpleWidget: TimDSButtonPill(
          text: 'Continuar via WhatsApp',
          type: TimDSButtonPillTypes.containedBlue,
          onPressed: () {},
        ),
        doubleWidget: TimDSButtonPill(
          text: 'Continuar via Chat',
          type: TimDSButtonPillTypes.outlineBlue,
          onPressed: () {},
        ),
      ), */
          TimDSBottomBarTermsAndButtons(
        isRow: true,
        simpleWidget: TimDSSelectorList(
          contentPadding: EdgeInsets.zero,
          bottomBorderColor: TimDSColors.transparent,
          label: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Li e aceito os',
                style: TimDSTypography.paragraphS.copyWith(
                  color: context.timDSTheme.textDarker,
                ),
              ),
              TimDSLink(
                text: 'Termos de Serviço',
                semanticsLabel: 'Termos de Serviço',
                type: TimDSLinkTypes.blue,
                fontSize: TimDSFontSizes.sm,
                onPressed: () => setState(
                  () {},
                ),
              ),
            ],
          ),
          selector: TimDSCheckbox(
            check: _checked,
            semanticsLabel: 'Li e aceito os termos de Serviço',
            type: TimDSCheckboxTypes.black,
            onChanged: (value) {
              setState(() {
                _checked = value ?? false;
              });
            },
          ),
        ),
        doubleWidget: TimDSButtonPill(
          text: 'Confirmar',
          semanticsLabel: 'Confirmar',
          type: TimDSButtonPillTypes.containedBlue,
          onPressed: _checked ? () => setState(() {}) : null,
        ),
      ),
    );
  }
}
