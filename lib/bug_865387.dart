import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:tim_ds/design_system/design_system.dart';

class Bug865387Page extends StatefulWidget {
  const Bug865387Page({super.key});

  @override
  State<Bug865387Page> createState() => _Bug865387PageState();
}

class _Bug865387PageState extends State<Bug865387Page> {
  final controller = TextEditingController();

  List<String> titles = ['C6 Bank', 'Banco do Brasil', 'Banco Itaú'];

  List<String> titlesFilter = [];

  bool searching = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const TimDSAppBar(
        title: 'Input',
        type: TimDSAppBarTypes.white,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            /* TimDSInputFixed(
              controller: controller,
              hintText: 'Pesquisar',
              type: TimDSInputFixedTypes.black,
              prefixIcon: TimDSIcons.search_right,
              suffixText: controller.text != '' ? 'Limpar' : null,
              suffixTextOnPressed: controller.text != ''
                  ? () {
                      setState(() {
                        controller.text = '';
                        titlesFilter.clear();
                      });
                    }
                  : null,
              onChanged: (value) {
                if (value.isNotEmpty) {
                  setState(() {
                    searching = true;
                  });
                } else {
                  setState(() {
                    searching = false;
                  });
                }

                if (searching) {
                  setState(() {
                    titlesFilter = titles
                        .where((element) => element.contains(value))
                        .toList();
                    searching = false;
                  });
                } else {
                  titlesFilter.clear();
                }

                if (kDebugMode) {
                  print(titlesFilter);
                }
              },
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: TimDSInputForm(
                labelText: 'Banco',
                type: TimDSInputFormTypes.black,
                hintText: 'Pesquisar',
                icon: TimDSIcons.chevron_right_2,
                onIconPress: () {},
                onChanged: (value) {
                  if (value.isNotEmpty) {
                    setState(() {
                      searching = true;
                    });
                  } else {
                    setState(() {
                      searching = false;
                    });
                  }

                  if (searching) {
                    setState(() {
                      titlesFilter = titles
                          .where((element) => element.contains(value))
                          .toList();
                      searching = false;
                    });
                  } else {
                    titlesFilter.clear();
                  }

                  print(titlesFilter);
                },
              ),
            ), */
            Builder(
              builder: (context) {
                if (searching && titlesFilter.isEmpty) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (titlesFilter.isNotEmpty) {
                  return ListView.builder(
                    itemCount: titlesFilter.length,
                    shrinkWrap: true,
                    itemBuilder: (context, index) {
                      return TimDSGenericSlot(
                        type: TimDSGenericSlotTypes.white,
                        padding: EdgeInsets.zero,
                        contentPadding: const EdgeInsets.symmetric(
                          vertical: 40.0,
                          horizontal: 24.0,
                        ),
                        title: title(titlesFilter[index]),
                        subtitle: subtitle('+2 instituições'),
                        onPressed: () {},
                      );
                    },
                  );
                } else if (titlesFilter.isEmpty) {
                  return ListView.builder(
                    itemCount: titles.length,
                    shrinkWrap: true,
                    itemBuilder: (context, index) {
                      return TimDSGenericSlot(
                        type: TimDSGenericSlotTypes.white,
                        padding: EdgeInsets.zero,
                        contentPadding: const EdgeInsets.symmetric(
                          vertical: 40.0,
                          horizontal: 24.0,
                        ),
                        title: title(titles[index]),
                        subtitle: subtitle('+5 instituições'),
                        onPressed: () {},
                      );
                    },
                  );
                }

                return Container();
              },
            ),
          ],
        ),
      ),
    );
  }

  Text title(String title) {
    return Text(
      title,
      style: TimDSTypography.paragraphM.copyWith(
        color: context.timDSTheme.textDarker,
        fontWeight: TimDSFontWeights.medium,
      ),
    );
  }

  Text subtitle(String subtitle) {
    return Text(
      subtitle,
      style: TimDSTypography.paragraphM.copyWith(
        color: context.timDSTheme.textDark,
      ),
    );
  }
}
