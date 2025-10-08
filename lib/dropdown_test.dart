import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:tim_ds/design_system/design_system.dart';

class DropdownPage extends StatefulWidget {
  const DropdownPage({super.key});

  @override
  State<DropdownPage> createState() => _DropdownPageState();
}

class _DropdownPageState extends State<DropdownPage> {
  bool isLoading = false; // Estado de loading
  bool isDropdownVisible =
      false; // Estado para controlar a visibilidade do dropdown
  final TextEditingController _inputController =
      TextEditingController(); // Controlador do input

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TimDSAppBar(
        title: 'Débito automático',
        type: TimDSAppBarTypes.white,
        leading: true,
        onPressedLeading: () {
          if (kDebugMode) {
            print('leading');
          }
        },
        semanticsLeading: 'voltar',
        action: true,
        onPressedAction: () {
          if (kDebugMode) {
            print('action');
          }
        },
        semanticsAction: 'botão fechar',
      ),
      backgroundColor: context.timDSTheme.backgroundLighter,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Informe os dados da sua conta bancária',
                style: TimDSTypography.headingXL.copyWith(
                  fontWeight: TimDSFontWeights.medium,
                ),
              ),
              const SizedBox(height: 16.0),
              Text(
                'Na data do seu vencimento, verifique seu débito através do extrato bancário.',
                style: TimDSTypography.paragraphM.copyWith(
                  color: context.timDSTheme.textDark,
                ),
              ),
              const SizedBox(height: 40.0),
              TimDSInputForm(
                labelText: 'Nome do Banco',
                hintText: 'Selecione',
                type: TimDSInputFormTypes.black,
                icon: TimDSIcons.arrow_chevron_bottom,
                disabled: isLoading, // Desabilita o input no estado de loading
                controller: _inputController, // Controlador do input

                onIconPress: () {
                  // Exibe a lista ao clicar no ícone
                  setState(() {
                    isDropdownVisible = !isDropdownVisible;
                  });
                },
              ),
              if (!isLoading &&
                  isDropdownVisible) // Exibe o dropdown apenas quando necessário
                TimDSDropdownDroplist(
                  type: TimDSDropdownDroplistTypes.white,
                  items: [
                    _buildDropdownItem(context, 'Itaú S.A'),
                    _buildDropdownItem(context, 'Caixa Econômica'),
                    _buildDropdownItem(context, 'Banco do Brasil'),
                    _buildDropdownItem(context, 'Santander'),
                    _buildDropdownItem(context, 'C6'),
                  ],
                ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: TimDSBottomBarButtons(
        type: TimDSBottomBarButtonsTypes.white,
        simpleWidget: TimDSButtonPill(
          text: 'Consultar notas fiscais',
          type: TimDSButtonPillTypes.containedBlue,
          loading: isLoading
              ? TimDSProgressIndicatorLoading(
                  size: 16.0,
                  type: TimDSProgressIndicatorLoadingTypes.lighter,
                )
              : null, // Mostra o indicador de loading
          onPressed: isLoading
              ? null // Desabilita o botão no estado de loading
              : () {
                  setState(() {
                    isLoading = true; // Ativa o estado de loading
                  });

                  // Simula uma operação assíncrona
                  Future.delayed(const Duration(seconds: 10), () {
                    setState(() {
                      isLoading = false; // Desativa o estado de loading
                    });
                  });
                },
        ),
      ),
    );
  }

  // Método para construir os itens do dropdown
  TimDSGenericSlot _buildDropdownItem(BuildContext context, String title) {
    return TimDSGenericSlot(
      type: TimDSGenericSlotTypes.white,
      bottomBorderColor: context.timDSTheme.borderMediumLight,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.0),
      ),
      title: Text(
        title,
        style: TimDSTypography.paragraphM.copyWith(
          fontWeight: TimDSFontWeights.medium,
          color: context.timDSTheme.textDarker,
        ),
      ),
      onPressed: () {
        // Atualiza o valor do input com o item selecionado
        setState(() {
          _inputController.text = title;
          isDropdownVisible = false; // Fecha o dropdown após a seleção
        });
      },
    );
  }
}
