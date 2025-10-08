import 'package:flutter/material.dart';
import 'package:tim_ds/design_system/design_system.dart';

enum LimitDateType {
  d15(15),
  d45(45),
  d90(90),
  d180(180),
  none(0);

  const LimitDateType(this.days);

  final int days;

  String get description => '$days dias';
}

extension BuildContextExtension on BuildContext {
  /// Gets the current theme of the application.
  TimDSThemeExtension get theme {
    return Theme.of(this).extension<TimDSThemeExtension>()!;
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final FocusNode _menuFocus = FocusNode();
  late final ValueNotifier<LimitDateType> _limitDateType;
  late final ValueNotifier<bool> _chargedServices;

  @override
  void initState() {
    super.initState();
    _limitDateType = ValueNotifier(LimitDateType.d15);
    _chargedServices = ValueNotifier(false);
  }

  @override
  void dispose() {
    _menuFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.only(
                top: 47,
                bottom: 16,
              ),
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: context.theme.borderMediumDark,
                  ),
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    alignment: Alignment.centerLeft,
                    padding: const EdgeInsets.only(left: 24, bottom: 16),
                    child: Semantics(
                      header: true,
                      child: Text(
                        'Período',
                        semanticsLabel: 'Filtrar por período',
                        style: TimDSTypography.headingL.copyWith(
                          fontWeight: TimDSFontWeights.medium,
                          color: context.theme.textDarker,
                        ),
                      ),
                    ),
                  ),
                  ValueListenableBuilder(
                    valueListenable: _limitDateType,
                    builder: (context, group, _) {
                      return ListView.builder(
                        padding: const EdgeInsets.only(left: 36),
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: LimitDateType.values.length,
                        itemBuilder: (context, index) {
                          final value = LimitDateType.values[index];
                          if (value == LimitDateType.none) {
                            return Container();
                          }
                          return Container(
                            height: 48,
                            alignment: Alignment.centerLeft,
                            child: Row(
                              children: [
                                TimDSRadioButton<LimitDateType>(
                                  value: value,
                                  groupValue: group,
                                  semanticsLabel: 'Selecionar',
                                  type: TimDSRadioButtonTypes.black,
                                  onChanged: (value) {
                                    _limitDateType.value = value;
                                  },
                                ),
                                const SizedBox(width: 36),
                                Text(
                                  value.description,
                                  style: TimDSTypography.paragraphM.copyWith(
                                    color: context.theme.textDarker,
                                  ),
                                ),
                                TimDSIconState(
                                  type: TimDSIconStateTypes.icon,
                                  icon: TimDSIcons.tim,
                                )
                              ],
                            ),
                          );
                        },
                      );
                    },
                  ),
                ],
              ),
            ),
            MergeSemantics(
              child: Container(
                alignment: Alignment.center,
                height: 80,
                padding: const EdgeInsets.only(
                  left: 36,
                ),
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: context.theme.borderMediumDark,
                    ),
                  ),
                ),
                child: ListenableBuilder(
                  listenable: Listenable.merge(
                    [
                      _chargedServices,
                    ],
                  ),
                  builder: (context, value) {
                    return GestureDetector(
                      onTap: () {
                        _chargedServices.value = !_chargedServices.value;
                      },
                      child: Row(
                        children: [
                          TimDSCheckbox(
                            check: _chargedServices.value,
                            type: TimDSCheckboxTypes.black,
                            onChanged: (value) {
                              _chargedServices.value = value ?? false;
                            },
                          ),
                          const SizedBox(width: 36),
                          Flexible(
                            child: Text(
                              'Mostrar serviços não tarifados',
                              style: TimDSTypography.paragraphM.copyWith(
                                color: context.theme.textDarker,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
