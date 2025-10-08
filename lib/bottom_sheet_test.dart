import 'package:flutter/material.dart';
import 'package:tim_ds/design_system/design_system.dart';

class BottomSheetPage extends StatefulWidget {
  const BottomSheetPage({super.key});

  @override
  State<BottomSheetPage> createState() => _BottomSheetPageState();
}

class _BottomSheetPageState extends State<BottomSheetPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const TimDSAppBar(title: 'TIM DS', type: TimDSAppBarTypes.blue),
      backgroundColor: context.timDSTheme.backgroundLighter,
      body: SingleChildScrollView(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 500),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 20),
                TimDSButtonPill(
                  text: 'Exibe Bottom Sheet DS',
                  semanticsLabel: 'Exibe Bottom Sheet DS',
                  type: TimDSButtonPillTypes.containedBlue,
                  onPressed: _showSheetDS,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showSheetDS() {
    Navigator.of(context).push(
      ModalBottomSheetRoute(
        builder: (context) {
          return Semantics(
            scopesRoute: true,
            explicitChildNodes: true,
            child: TimDSBottomSheet(
              type: TimDSBottomSheetTypes.close,
              semanticsIcon: 'Fechar',
              onIconTap: () => Navigator.of(context).pop(),
              maxHeight: context.timDSHeight,
              /* bottomNavigationBar: TimDSBottomBarButtons(
                type: TimDSBottomBarButtonsTypes.white,
                simpleWidget: TimDSButtonPill(
                  text: 'Fechar',
                  semanticsLabel: 'Fechar',
                  type: TimDSButtonPillTypes.containedBlue,
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ), */
              child: SafeArea(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Center(
                      child: TimDSIcon(
                        size: 40,
                        TimDSIcons.notifications_info,
                        color: context.timDSTheme.textPrimary,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(
                        top: 24,
                        left: 49.5,
                        right: 49.5,
                      ),
                      child: Text(
                        'uuhasuashuashahsiohiashioashioasihasihoashioaishoioahsihaoshiaosiohasiohasihohioasihoashiasihasihashioihoasihoaiohsiohasiohasiohasiohasihoaioshiaohshiasihoasihosaiohasiohasiohashishiosaohihoiasihoaiohioashiohasoihashiashisaihosaihosaiohsaihoshihiashisaiohsaiohioshaiohsaihsahishaihiashisohsaoisaiooisaoisaohsa importante saber',
                        textAlign: TextAlign.center,
                        style: TimDSTypography.headingL.copyWith(
                          fontWeight: TimDSFontWeights.medium,
                          color: context.timDSTheme.textDarker,
                          fontSize: TimDSFontSizes.l,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(
                        top: 16,
                        left: 49.5,
                        right: 49.5,
                      ),
                      child: Text(
                        'Acompanhe a realização do débito na sua data de vencimento através do seu extrato bancário.\n\nFique atento! Enviaremos a status da sua solicitação de pagamento em débito automático via SMS, Quando sua próxima fatura TIM for gerada, o seu banco será informado sobre sua solicitação para pagamento em Debito Automático.\n\nAcompanhe a realização do débito na sua data de vencimento através do seu extrato bancário.\n\nFique atento! Enviaremos a status da sua solicitação de pagamento em débito automático via SMS',
                        textAlign: TextAlign.center,
                        style: TimDSTypography.paragraphM.copyWith(
                          fontWeight: TimDSFontWeights.medium,
                          color: context.timDSTheme.textDark,
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 48.0,
                    ),
                  ],
                ),
              ),
            ),
          );
        },
        isScrollControlled: false,
      ),
    );
  }
}
