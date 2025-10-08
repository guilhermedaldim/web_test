import 'package:flutter/material.dart';
import 'package:tim_ds/design_system/design_system.dart';

class Bug841665Page extends StatefulWidget {
  const Bug841665Page({super.key});

  @override
  State<Bug841665Page> createState() => _Bug841665PageState();
}

class _Bug841665PageState extends State<Bug841665Page> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TimDSAppBar(
        type: TimDSAppBarTypes.white,
        title: 'Editar dependente',
        onPressedAction: () => Navigator.pop(context),
        action: true,
      ),
      body: Align(
        alignment: Alignment.topCenter,
        child: SizedBox(
          width: 632.0,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                TimDSGenericSlot(
                  type: TimDSGenericSlotTypes.blue,
                  padding: EdgeInsets.zero,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 24.0,
                    vertical: 40.0,
                  ),
                  title: Text(
                    'Nome do dependente',
                    style: TimDSTypography.paragraphM.copyWith(
                      color: context.timDSTheme.textDark,
                    ),
                  ),
                  trailing: const TimDSFlag(
                    text: 'Flag',
                    type: TimDSFlagTypes.green,
                    iconLeft: true,
                    icon: TimDSIcons.clock,
                  ),
                  /* trailingWidth:
                      context.timDSScale > 1.5 ? context.timDSWidth * 0.4 : null, */
                ),
                TimDSGenericSlot(
                  type: TimDSGenericSlotTypes.blue,
                  padding: EdgeInsets.zero,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 24.0,
                    vertical: 40.0,
                  ),
                  title: Text(
                    'Nome do dependente',
                    style: TimDSTypography.paragraphM.copyWith(
                      color: context.timDSTheme.textDark,
                    ),
                  ),
                  trailing: const TimDSIcon(TimDSIcons.arrow_chevron_right),
                  /* trailingWidth:
                      context.timDSScale > 1.5 ? context.timDSWidth * 0.4 : null, */
                ),
                TimDSGenericSlot(
                  type: TimDSGenericSlotTypes.blue,
                  padding: EdgeInsets.zero,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 24.0,
                    vertical: 40.0,
                  ),
                  title: Text(
                    'Nome do dependente',
                    style: TimDSTypography.paragraphM.copyWith(
                      color: context.timDSTheme.textDark,
                    ),
                  ),
                  trailing: TimDSButtonPill(
                    text: 'Contratar aaaasasassaasasasasasasasasasasasasasasas',
                    type: TimDSButtonPillTypes.containedBlue,
                    onPressed: () {},
                  ),
                  /* trailingWidth:
                      context.timDSScale > 1.5 ? context.timDSWidth * 0.4 : null, */
                ),
                TimDSGenericSlot(
                  type: TimDSGenericSlotTypes.blue,
                  padding: EdgeInsets.zero,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 24.0,
                    vertical: 40.0,
                  ),
                  title: Text(
                    'Limite de internet 5,0',
                    style: TimDSTypography.paragraphM.copyWith(
                      color: context.timDSTheme.textDark,
                    ),
                  ),
                  trailing: TimDSLink(
                    text: 'Gerenciar internet asasddasdadasdasdasdasdasdasd',
                    type: TimDSLinkTypes.blue,
                    onPressed: () {},
                  ),
                  /* trailingWidth:
                      context.timDSScale > 1.5 ? context.timDSWidth * 0.4 : null, */
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
