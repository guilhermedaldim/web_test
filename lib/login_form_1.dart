// ignore_for_file: unused_element

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tim_ds/design_system/design_system.dart';
import 'package:web_test/teste_semantics.dart';

enum ValuesRadioButton { a, b }

class LoginFormController with ChangeNotifier {
  LoginFormController();
}

class LoginForm1 extends StatefulWidget {
  const LoginForm1({super.key});

  @override
  State<LoginForm1> createState() => _LoginForm1State();
}

class _LoginForm1State extends State<LoginForm1>
    with SingleTickerProviderStateMixin {
  final textController1 = TextEditingController();
  final textController2 = TextEditingController();
  final textController3 = TextEditingController();

  final formController = LoginFormController();

  final FocusNode focusNode1 = FocusNode();
  final FocusNode focusNode2 = FocusNode();
  final FocusNode focusNode3 = FocusNode();

  late TabController tabController;

  int click = 0;

  bool radioButtonValue = false;

  //ValuesRadioButton? _character = ValuesRadioButton.a;

  bool notification = false;

  @override
  void initState() {
    tabController = TabController(length: 2, vsync: this);
    super.initState();
  }

  final FocusNode _menuFocus = FocusNode();

  @override
  void dispose() {
    _menuFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
      value: formController,
      child: Consumer<LoginFormController>(
        builder: (_, controller, __) {
          return Scaffold(
            appBar: TimDSHeader(
              mobile: TimDSHeaderMobile(
                onIconPressed: () {},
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
                hasNotification: true,
                tag: TimDSTag(
                  text: 'Lorem ipsum',
                  iconRight: true,
                  type: TimDSTagTypes.white,
                  semanticsLabel: 'label tag',
                  onPressed: () {},
                ),
                semanticsHeader: 'header',
                semanticsLogo: 'logo',
                semanticsMenu: 'menu',
                semanticsNotification: 'notification',
              ),
              desktop: TimDSHeaderDesktop(
                semanticsLabel: 'label desktop',
                semanticsLogo: 'logo',
                //semanticsHeader: 'header desktop',
                logo: const TimDSIcon(
                  TimDSIcons.logo_tim,
                ),
                tag: TimDSTag(
                  text: '11 98104-0082',
                  type: TimDSTagTypes.black,
                  onPressed: () {},
                  semanticsLabel: 'label tag',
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
                /* items: [
                  TimDSHeaderDesktopChildrenClass(
                    text: 'Link 1',
                    onPressed: () {
                      setState(() {
                        click++;
                      });
                    },
                  ),
                  TimDSHeaderDesktopChildrenClass(
                    text: 'Link 2',
                    onPressed: () {
                      setState(() {
                        click++;
                      });
                    },
                  ),
                  TimDSHeaderDesktopChildrenClass(
                    text: 'Link 2',
                    onPressed: () {
                      setState(() {
                        click++;
                      });
                    },
                  ),
                ], */
              ),
            ),
            /* appBar: TimDSAppBar(
              title: 'widget.title',
              type: TimDSAppBarTypes.blue,
              leading: true,
              //action: true,
              semanticsLeading: 'leading',
              semanticsAction: 'action',
              semanticsLabel: 'label',
              semanticsAppBar: 'appBar',
              //onPressedAction: () {},
              onPressedLeading: () => Navigator.pop(context),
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
                  )
                ],
              ),
            ), */
            backgroundColor: context.timDSTheme.backgroundLighter,
            body: Semantics(
              child: Center(
                child: SizedBox(
                  width: 632.0,
                  child: SingleChildScrollView(
                    child: Scrollbar(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          /* const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 24.0),
                            child: Text(
                              "\u{270b} \u{2764} \u{1f44a} \u{1f44b} \u{1f44c} \u{1f44d}",
                              style: TimDSTypography.emojis,
                            ),
                          ),
                          const SizedBox(height: 24.0),
                          const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 24.0),
                            child: Text(
                              "😀😁😂🤣😃😄😅😆😉😊😋😎😍😘😗😙😚🙂🤗👍👋👌👏🙏👊🤛🤜🤞✋🤚❤",
                              style: TimDSTypography.emojis,
                            ),
                          ),
                          const SizedBox(height: 24.0), */
                          /*  DottedBorder(
                            borderType: BorderType.RRect,
                            radius: const Radius.circular(12.0),
                            color: context.timDSTheme.borderDarker,
                            dashPattern: const [5.0, 5.0],
                            child: const TimDSInputForm(
                              labelText: 'Teste',
                              type: TimDSInputFormTypes.black,
                              icon: TimDSIcons.arrow_chevron_right,
                            ),
                          ), */
                          const SizedBox(height: 48.0),
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 24.0,
                            ),
                            child: Text(
                              'Confirme se está tudo certo',
                              style: TimDSTypography.headingXL.copyWith(
                                fontWeight: TimDSFontWeights.medium,
                              ),
                            ),
                          ),
                          TimDSGenericSlot(
                            type: TimDSGenericSlotTypes.white,
                            padding: EdgeInsets.zero,
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 24.0,
                              vertical: 40.0,
                            ),
                            bottomBorderColor: TimDSColors.transparent,
                            title: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Você receberá o crédito de',
                                  style: TimDSTypography.paragraphM.copyWith(
                                    color: context.timDSTheme.textDark,
                                  ),
                                ),
                                Text(
                                  'R\$ 5,00',
                                  style: TimDSTypography.display5XL.copyWith(
                                    fontWeight: TimDSFontWeights.thin,
                                  ),
                                ),
                                Text(
                                  '+ taxa de R\$ 2,00',
                                  style: TimDSTypography.paragraphM.copyWith(
                                    color: context.timDSTheme.textDark,
                                  ),
                                ),
                                Text(
                                  'Total debitado na próxima recarga R\$ 7,00',
                                  style: TimDSTypography.paragraphM.copyWith(
                                    color: context.timDSTheme.textPositiveDark,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          /* Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 24.0,
                            ),
                            child: TimDSButtonPill(
                              text: 'TIM Button',
                              type: TimDSButtonPillTypes.containedBlue,
                              //loading: const CircularProgressIndicator(),
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => const TokenPage(),
                                  ),
                                );
                              },
                            ),
                          ), */
                          const SizedBox(height: 24.0),
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 24.0,
                            ),
                            child: TimDSInputForm(
                              type: TimDSInputFormTypes.black,
                              controller: TextEditingController(),
                              labelText: 'Confirme o e-mail acima',
                              errorMessage:
                                  'Por favor preencha um email válido',
                              helperText:
                                  'Por favor preencha um email válido assaasasasassaassaasasasasasasassaasas',
                              /* counter: const Text(
                                '1/200 caracteres asdasdasddasdasdasadsdaaddadadadadasdsa',
                                style: TimDSTypography.paragraphXS,
                                overflow: TextOverflow.ellipsis,
                              ), */
                            ),
                          ),
                          if (notification) ...[
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 24.0,
                              ),
                              child: TimDSNotificationToast(
                                type: TimDSNotificationToastTypes.gray,
                                semanticsLabel: 'notification semantics',
                                leading: TimDSIcons.t_icon_large,
                                leadingColor: context.theme.textDarker,
                                text:
                                    'Acesse o App Meu TIM e gerencie tudo pelo aplicativo',
                                link: TimDSLink(
                                  text: 'Abrir app',
                                  type: TimDSLinkTypes.blue,
                                  onPressed: () {},
                                ),
                                trailing: true,
                                onPressed: () => Navigator.pop(context),
                              ),
                            ),
                          ] else ...[
                            const SizedBox(height: 48.0),
                            const Padding(
                              padding: EdgeInsets.symmetric(horizontal: 24.0),
                              child: Text(
                                'Você tem 1 fatura em aberto 😀',
                                style: TimDSTypography.headingL,
                              ),
                            ),
                          ],
                          const SizedBox(height: 24.0),
                          const TimDSSupply(
                            disabled: false,
                          ),
                          const SizedBox(height: 24.0),
                          TimDSGenericSlot(
                            padding: EdgeInsets.zero,
                            semanticsLabel: 'generic semantics',
                            contentPadding: const EdgeInsets.symmetric(
                              vertical: 40.0,
                              horizontal: 24.0,
                            ),
                            type: TimDSGenericSlotTypes.white,
                            title: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Maio 2024',
                                  style: TimDSTypography.paragraphM,
                                ),
                                Text(
                                  'R\$ 101,99 venceu em 09/05/2024',
                                  style: TimDSTypography.paragraphXS.copyWith(
                                    color: context.timDSTheme.textDark,
                                  ),
                                ),
                                const SizedBox(height: 8.0),
                                const TimDSFlag(
                                  text: 'Em atraso',
                                  type: TimDSFlagTypes.red,
                                  iconLeft: true,
                                  icon: TimDSIcons.warning,
                                ),
                              ],
                            ),
                            trailing: const TimDSIcon(TimDSIcons.arrow_right),
                            onPressed: () {},
                          ),
                          const SizedBox(height: 24.0),
                          TimDSGenericSlot(
                            padding: EdgeInsets.zero,
                            //semanticsLabel: 'generic semantics',
                            contentPadding: const EdgeInsets.symmetric(
                              vertical: 40.0,
                              horizontal: 24.0,
                            ),
                            type: TimDSGenericSlotTypes.white,
                            title: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Maio 2024',
                                  style: TimDSTypography.paragraphM,
                                ),
                                Text(
                                  'R\$ 101,99 venceu em 09/05/2024',
                                  style: TimDSTypography.paragraphXS.copyWith(
                                    color: context.timDSTheme.textDark,
                                  ),
                                ),
                                const SizedBox(height: 8.0),
                                const TimDSFlag(
                                  text: 'Em atraso',
                                  type: TimDSFlagTypes.red,
                                  iconLeft: true,
                                  icon: TimDSIcons.warning,
                                ),
                              ],
                            ),
                            trailing: TimDSButtonPill(
                              text: 'TIM Button',
                              type: TimDSButtonPillTypes.getByString(
                                'containedBlue',
                              ),
                              onPressed: () {
                                setState(() {
                                  notification = !notification;
                                });
                              },
                              semanticsLabel: 'semantics button',
                            ),
                            //onPressed: () {},
                          ),
                          const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 24.0),
                            child: Text(
                              'Gerenciamento de conta',
                              style: TimDSTypography.headingXL,
                            ),
                          ),
                          const SizedBox(height: 24.0),
                          TimDSListLineChart(
                            type: TimDSListLineChartTypes.available,
                            state: TimDSListLineChartState.balance,
                            leadingState: TimDSListLineChartLeadingState.letter,
                            letter: 'V',
                            icon: TimDSIcons.gift,
                            avatar: Image.asset(
                              'assets/images/logo_hbo-max.png',
                            ),
                            onTooltipTap: () {},
                            activityText: 'widget.activityText',
                            title: 'widget.title',
                            subtitle: 'widget.subtitle',
                            current: '80GB',
                            total: 'de 100GB',
                            progressValue: 0.8,
                            semanticsLabel: 'semantics label line',
                            semanticsActivity: 'semantics activity',
                            semanticsProgress: 'semantics progress',
                            semanticsText: 'semantics text',
                            semanticsToolTip: 'semantics tooltip',
                            semanticsValueProgress: '0.8',
                          ),
                          const SizedBox(height: 24.0),
                          Padding(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 24.0),
                            child: TimDSCardFaq(
                              text: 'Configuração da conta',
                              type: TimDSCardFaqTypes.mediumIcon,
                              colorScheme: TimDSCardFaqColorSchemes.white,
                              icon: TimDSIcons.basic_settings,
                              onPressed: () {},
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                /* SingleChildScrollView(
                  child: Scrollbar(
                    child: Padding(
                      padding: const EdgeInsets.all(24.0),
                      child: Column(
                        children: [
                          /* TimDSButtonOverflow(
                            text: 'text',
                            type: TimDSButtonOverflowTypes.black,
                            onPressed: () {},
                            semanticsLabel: 'semantics overflow',
                          ) */
                          /* Text(
                            click.toString(),
                            key: const Key('click'),
                          ), */
                          /* const SizedBox(height: 24.0),
                          TimDSLink(
                            text: 'Link',
                            type: TimDSLinkTypes.blue,
                            key: const Key('link'),
                            onPressed: () {
                              setState(() {
                                click++;
                              });
                            },
                            semanticsLabel: 'semantics link',
                          ), */
                          /* const SizedBox(height: 24.0),
                          TimDSButtonTextLink(
                            text: 'text',
                            type: TimDSButtonTextLinkTypes.blue,
                            onPressed: () {
                              setState(() {
                                click++;
                              });
                            },
                          ), */
              
                          /* TimDSBottomBarIconsAndTexts(
                            type: TimDSBottomBarIconsAndTextsTypes.white,
                            content: const Text('Bottom bar text and icons'),
                            iconLeading: TimDSIcons.accessibility,
                            iconTrailing: TimDSIcons.apple_black,
                            onTap: () {},
                            semanticsLabelTrailingButton: 'trailing',
                            semanticsBottomBar: 'icons and texts',
                            semanticsIconState: 'icon state',
                          ),
                          const SizedBox(height: 24.0),
                          TimDSBottomBarResume(
                            type: TimDSBottomBarResumeTypes.buttonTrue,
                            content: Semantics(
                              label: 'text',
                              excludeSemantics: true,
                              child: const Text(
                                'Bottom bar resume',
                                semanticsLabel: 'text',
                              ),
                            ),
                            semanticsBottomBar: 'semantics bottom bar',
                            semanticsLabelLeadingButton: 'semantics leading',
                            semanticsButton: 'semantics botao',
                            //onTap: () {},
                            onButtonTap: () {},
                            buttonText: 'TIM button',
                          ),
                          const SizedBox(height: 24.0), */
                          /*  TimDSTabBar(
                            type: TimDSTabBarTypes.white,
                            controller: tabController,
                            isScrollable: false,
                            semanticsTabBar: 'tab bar',
                            tabs: const [
                              TimDSTab(
                                semanticsCount: 'notificação',
                                semanticsLabel: 'item 1',
                                title: 'Lorem ipsum dolor sit ame',
                                count: 11,
                              ),
                              TimDSTab(
                                title: 'Lorem ipsum',
                                semanticsLabel: 'item 2',
                              ),
                            ],
                          ),
                          const SizedBox(height: 24.0), */
                          /*  const SizedBox(height: 24.0),
                          TimDSCircleProgress(
                            type: TimDSCircleProgressTypes.letter,
                            colorScheme: TimDSCircleProgressColorScheme.black,
                            currentAmount: 0.8,
                            totalAmount: 1,
                            name: 'Guilherme',
                            text: 'texto',
                            letter: 'G',
                            link: TimDSLink(
                              text: 'link',
                              type: TimDSLinkTypes.blue,
                              onPressed: () {},
                              semanticsLabel: 'link',
                            ),
                            onPressedAdd: () {},
                            semanticsContent: 'content',
                            semanticsLabel: 'label circle',
                            semanticsName: 'name',
                            semanticsProgress: 'progresso',
                            notificationFeedback: const TimDSNotificationFeedback(
                              type: TimDSNotificationFeedbackTypes.iconYellow,
                              colorScheme:
                                  TimDSNotificationFeedbackColorSchemes.white,
                              semanticsContent: 'content notification',
                              content: TimDSIcons.warning,
                            ),
                          ),
                          const SizedBox(height: 24.0),
                          TimDSGenericSlot(
                            semanticsLabel: 'label generic',
                            padding: EdgeInsets.zero,
                            contentPadding: const EdgeInsets.symmetric(
                              vertical: 40.0,
                              horizontal: 24.0,
                            ),
                            type: TimDSGenericSlotTypes.white,
                            title: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Maio 2024',
                                  style: TimDSTypography.paragraphM,
                                ),
                                Text(
                                  'R\$ 101,99 venceu em 09/05/2024',
                                  style: TimDSTypography.paragraphXS.copyWith(
                                    color: context.timDSTheme.textDark,
                                  ),
                                ),
                                const SizedBox(height: 8.0),
                                const TimDSFlag(
                                  text: 'Em atraso',
                                  type: TimDSFlagTypes.red,
                                  iconLeft: true,
                                  icon: TimDSIcons.warning,
                                ),
                              ],
                            ),
                            trailing: const TimDSIcon(TimDSIcons.arrow_right),
                            onPressed: () {},
                          ), */
                          
                          /*  const SizedBox(height: 24.0),
                          TimDSMenuDesktop(
                            semanticsLabel: 'menu desktop',
                            items: [
                              TimDSMenuDesktopChildrenClass(
                                text: 'widget.textItemOne',
                                icon: TimDSIcons.grid_apps,
                                counter: '73',
                                onTap: () {},
                                semanticsCounter: 'counter',
                                semanticsLabel: 'item 1',
                                semanticsText: 'text 1',
                              ),
                              TimDSMenuDesktopChildrenClass(
                                text: 'widget.textItemTwo',
                                icon: TimDSIcons.note,
                                hasUpdate: true,
                                onTap: () {},
                                semanticsLabel: 'item 2',
                                semanticsText: 'text 2',
                              ),
                              TimDSMenuDesktopChildrenClass(
                                text: 'widget.textItemThree',
                                icon: TimDSIcons.shopping_bag,
                                onTap: () {},
                                semanticsLabel: 'item 3',
                                semanticsText: 'text 3',
                              ),
                              TimDSMenuDesktopChildrenClass(
                                text: 'widget.textItemFour',
                                icon: TimDSIcons.support,
                                onTap: () {},
                                semanticsLabel: 'item 4',
                                semanticsText: 'text 4',
                              ),
                              TimDSMenuDesktopChildrenClass(
                                text: 'widget.textItemFive',
                                icon: TimDSIcons.menu,
                                onTap: () {},
                                semanticsLabel: 'item 5',
                                semanticsText: 'text 5',
                              ),
                            ],
                          ), */
                          /* const SizedBox(height: 24.0),
                          TimDSPictureDependents(
                            name: 'Guilherme',
                            type: TimDSPictureDependentsTypes.edit,
                            onIconTap: () {},
                            text: 'texto',
                            semanticsButton: 'adicionar',
                            semanticsLetter: 'letter',
                            semanticsName: 'nome',
                            semanticsText: 'semantics text',
                          ),
                          const SizedBox(height: 24.0),
                          TimDSPictureProfile(
                            type: TimDSPictureProfileTypes.black,
                            picture: Image.asset('assets/images/fundo_homem.png'),
                            name: 'João',
                            text: 'Texto',
                            link: TimDSLink(
                              text: 'link',
                              type: TimDSLinkTypes.blue,
                              onPressed: () {},
                              semanticsLabel: 'semantics link',
                            ),
                            onIconTap: () {},
                            semanticsButton: 'clique aqui',
                            semanticsName: 'name',
                            semanticsText: 'text',
                          ), */
                          /* const SizedBox(height: 24.0),ß
                          const TimDSProgressIndicatorReceptive(
                            animationDuration: Duration(milliseconds: 800),
                            semanticsLabel: 'label progress',
                          ), */
                          /* const SizedBox(height: 24.0),
                          TimDSTopSheet(
                            type: TimDSTopSheetTypes.close,
                            colorScheme: TimDSTopSheetColorSchemes.blue,
                            iconText: 'widget.iconText',
                            semanticsIcon: 'semantics icon',
                            semanticsLabel: 'semantics label',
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
                                )
                              ],
                            ),
                            child: Column(
                              children: [
                                TimDSIcon(
                                  TimDSIcons.check,
                                  color: context.timDSTheme.textPositive,
                                  size: 40.0,
                                ),
                                const SizedBox(height: 24.0),
                                SizedBox(
                                  width: 257.0,
                                  child: Text(
                                    'widget.text',
                                    textAlign: TextAlign.center,
                                    style: TimDSTypography.headingXL.copyWith(
                                      color: context.timDSTheme.textLighter,
                                      fontWeight: TimDSFontWeights.medium,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ), */
                          /* const SizedBox(height: 24.0),
                          _mainWidget(context.timDSTheme), */
                          /* const SizedBox(height: 24.0),
                          TimDSTracking(
                            type: TimDSTrackingType.positive,
                            pointScheme:
                                TimDSTrackingPointScheme.endPointComplete,
                            title: 'widget.title',
                            description: 'widget.description',
                            indicatorPosition: 1,
                            textButton: 'TIM Button',
                            onPressed: () {},
                            semanticsLabel: 'label tracking',
                            semanticsTitle: 'titulo',
                            semanticsTextButton: 'tim botão',
                            semanticsDescription: 'descrição',
                          ), */
                          /*  const SizedBox(height: 24.0),
                          SizedBox(
                            height: 100,
                            child: TimDSStoriesGroup(
                              horizontalPadding: 24,
                              semanticsLabel: 'stories group',
                              items: [
                                TimDSStoriesItemData(
                                  semanticsButtonClose: 'botão fechar',
                                  semanticsImage: 'imagem',
                                  semanticsLabel: 'label item data',
                                  semanticsTag: 'tag',
                                  semanticsTitle: 'título',
                                  content: [
                                    _progressIndicatorFeedBuilder(
                                      context.timDSTheme.surfaceContentNegative,
                                    ),
                                    _progressIndicatorFeedBuilder(
                                      context.timDSTheme.surfaceContentNegative,
                                    ),
                                    _progressIndicatorFeedBuilder(
                                      context.timDSTheme.surfaceContentNegative,
                                    ),
                                  ],
                                  image:
                                      const AssetImage('assets/images/ifood.png'),
                                  unseen: false,
                                  title:
                                      _getTextOrNullOnEmpy('widget.storieText'),
                                  tagText:
                                      _getTextOrNullOnEmpy('widget.storieTag'),
                                ),
                                TimDSStoriesItemData(
                                  semanticsButtonClose: 'botão fechar',
                                  semanticsImage: 'imagem',
                                  semanticsLabel: 'label item data',
                                  semanticsTag: 'tag',
                                  semanticsTitle: 'título',
                                  content: [
                                    _progressIndicatorFeedBuilder(
                                      context.timDSTheme.textDarker,
                                    ),
                                    _progressIndicatorFeedBuilder(null),
                                    _progressIndicatorFeedBuilder(
                                      context.timDSTheme.textDarker,
                                    ),
                                  ],
                                  image:
                                      const AssetImage('assets/images/uber.png'),
                                  unseen: true,
                                  title:
                                      _getTextOrNullOnEmpy('widget.storieText'),
                                  tagText:
                                      _getTextOrNullOnEmpy('widget.storieTag'),
                                ),
                                TimDSStoriesItemData(
                                  semanticsButtonClose: 'botão fechar',
                                  semanticsImage: 'imagem',
                                  semanticsLabel: 'label item data',
                                  semanticsTag: 'tag',
                                  semanticsTitle: 'título',
                                  content: [
                                    _progressIndicatorFeedBuilder(null),
                                    _progressIndicatorFeedBuilder(null),
                                    _progressIndicatorFeedBuilder(null),
                                  ],
                                  image: const AssetImage(
                                      'assets/images/prime_video.png'),
                                  unseen: true,
                                  title:
                                      _getTextOrNullOnEmpy('widget.storieText'),
                                  tagText: null,
                                ),
                              ],
                            ),
                          ), */
                          /* TimDSTag(
                            text: '42 9 9995-9345',
                            type: TimDSTagTypes.black,
                            activeSemanticsButton: false,
                            semanticsLabel: 'semantics tag',
                            onPressed: () {},
                          ),
                          SizedBox(height: 24.0), */
                          /* TimDSStoreItem(
                            title: 'title',
                            subtitle: 'subtitle',
                            type: TimDSStoreItemTypes.black,
                            iconState: TimDSIconState(
                              type: TimDSIconStateTypes.iconBorder,
                              icon: TimDSIcons.tim_chip,
                            ),
                            onTap: () {},
                            coinValue: 45,
                            coinImage: Image.asset(
                              'assets/images/ifood.png',
                              semanticLabel: 'semantics image',
                            ),
                            semanticsLabel: 'semantics label',
                            semanticsCoinValue: 'semantics coin',
                            semanticsSubtitle: 'semantics subtitle',
                            semanticsTitle: 'semantics title',
                          ),
                          SizedBox(height: 24.0), */
                          /* TimDSNotificationBanner(
                            type: TimDSNotificationBannerTypes.blue,
                            text: 'text',
                            trailing: TimDSIcon(TimDSIcons.apple_color),
                            leading: TimDSIcon(TimDSIcons.apple_black),
                            link: TimDSLink(
                              text: 'link',
                              type: TimDSLinkTypes.red,
                              semanticsLabel: 'semantics link',
                            ),
                            semanticsLabel: 'semantics label',
                            semanticsText: 'semantics text',
                            semanticsTrailing: 'semantics trailing',
                          ),
                          SizedBox(height: 24.0),
                          TimDSNotificationFeedback(
                            type: TimDSNotificationFeedbackTypes.countGreen,
                            colorScheme:
                                TimDSNotificationFeedbackColorSchemes.white,
                            content: '99',
                            semanticsContent: 'semantics content',
                          ),
                          SizedBox(height: 24.0),
                          TimDSNotificationStatus(
                            type: TimDSNotificationStatusTypes.negative,
                            title: 'title',
                            icon: TimDSIcons.clock,
                            semanticsLabel: 'semantics status',
                          ),
                          SizedBox(height: 24.0),
                          TimDSNotificationToast(
                            type: TimDSNotificationToastTypes.red,
                            leading: TimDSIcons.t_icon_large,
                            text: 'text',
                            count: 4,
                            trailing: true,
                            link: TimDSLink(
                              text: 'link',
                              type: TimDSLinkTypes.blue,
                              semanticsLabel: 'semantics link',
                            ),
                            onPressed: () {},
                            semanticsCount: 'semantics count',
                            semanticsLabel: 'semantics label',
                            semanticsText: 'semantics text',
                            semanticsTrailing: 'semantics trailing',
                          ),
                          SizedBox(height: 24.0),
                          TimDSDropdownDroplist(
                            type: TimDSDropdownDroplistTypes.white,
                            items: [
                              TimDSGenericSlot(
                                padding: EdgeInsets.zero,
                                contentPadding: const EdgeInsets.all(24.0),
                                type: TimDSGenericSlotTypes.white,
                                bottomBorderColor:
                                    context.timDSTheme.borderMediumLight,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16.0),
                                ),
                                title: Text(
                                  'Option 1',
                                  style: TimDSTypography.paragraphM.copyWith(
                                    fontWeight: TimDSFontWeights.medium,
                                    color: context.timDSTheme.textDarker,
                                  ),
                                ),
                                trailing: TimDSLink(
                                  text: 'link',
                                  type: TimDSLinkTypes.blue,
                                  onPressed: () {},
                                  semanticsLabel: 'semantics link',
                                ),
                              ),
                              TimDSGenericSlot(
                                padding: EdgeInsets.zero,
                                contentPadding: const EdgeInsets.all(24.0),
                                type: TimDSGenericSlotTypes.white,
                                bottomBorderColor:
                                    context.timDSTheme.borderMediumLight,
                                title: Text(
                                  'Option 2',
                                  style: TimDSTypography.paragraphM.copyWith(
                                    fontWeight: TimDSFontWeights.medium,
                                    color: context.timDSTheme.textDarker,
                                  ),
                                ),
                                trailing: TimDSLink(
                                  text: 'link',
                                  type: TimDSLinkTypes.blue,
                                  onPressed: () {},
                                  semanticsLabel: 'semantics link',
                                ),
                              ),
                              TimDSGenericSlot(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 16.0),
                                contentPadding: const EdgeInsets.symmetric(
                                  vertical: 24.0,
                                  horizontal: 8.0,
                                ),
                                type: TimDSGenericSlotTypes.white,
                                bottomBorderColor:
                                    context.timDSTheme.borderMediumLight,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16.0),
                                ),
                                title: Text(
                                  'Option 3',
                                  style: TimDSTypography.paragraphM.copyWith(
                                    fontWeight: TimDSFontWeights.medium,
                                    color: context.timDSTheme.textDarker,
                                  ),
                                ),
                                trailing: TimDSLink(
                                  text: 'link',
                                  type: TimDSLinkTypes.blue,
                                  onPressed: () {},
                                  semanticsLabel: 'semantics link',
                                ),
                              ),
                            ],
                            title: 'title',
                            iconTrailing: TimDSIcons.close,
                            semanticsButton: 'semantics button',
                            semanticsLabel: 'semantics label',
                            semanticsTitle: 'semantics title',
                          ), */
                          /* Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 24,
                              vertical: 24,
                            ),
                            child: TimDSCarouselSteps(
                              gap: 0,
                              carouselSlideType: TimDSCarouselSlideTypes.white,
                              semanticsLabel: 'semantics steps',
                              semanticsSlide: 'Slide 1 de 3',
                              items: List<TimDSCarouselStepsChildren>.generate(
                                3,
                                (index) => TimDSCarouselStepsChildren(
                                  content: ColoredBox(
                                    color: Colors.blue,
                                    child: Semantics(
                                      label: 'Conteúdo do slide ${index + 1}',
                                      focusable: true,
                                      container: true,
                                      child: Text(
                                          'Texto de conteúdo do slide ${index + 1}'),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ), */
                          /* const Text(
                            'Ligações internacionais',
                            semanticsLabel: 'semantics text',
                          ),
                          const SizedBox(height: 24.0),
                          TimDSListLineChart(
                            type: TimDSListLineChartTypes.available,
                            state: TimDSListLineChartState.balance,
                            icon: TimDSIcons.gift,
                            onTooltipTap: () {},
                            activityText: 'widget.activityText',
                            title: 'widget.title',
                            subtitle: 'widget.subtitle',
                            current: '80GB',
                            total: 'de 100GB',
                            progressValue: 0.8,
                            semanticsLabel: 'label line',
                            semanticsActivity: 'activity',
                            semanticsProgress: 'progress',
                            semanticsText: 'text',
                            semanticsToolTip: 'tooltip',
                            semanticsValueProgress: '0.8',
                          ), */
                          /*  ElevatedButton(
                            onPressed: () {},
                            child: Text(
                              'texto de teste',
                              semanticsLabel: 'semantics text',
                            ),
                          ),
                          const SizedBox(height: 24.0),
                          TimDSButtonPill(
                            text: 'TIM Button',
                            type: TimDSButtonPillTypes.containedBlue,
                            onPressed: () {
                              print('pill');
                            },
                            semanticsLabel: 'semantics button',
                          ),
                          const SizedBox(height: 24.0),
                          TimDSRadioButton(
                            value: ValuesRadioButton.a,
                            groupValue: _character,
                            type: TimDSRadioButtonTypes.black,
                            semanticsLabel: 'semantics radio a',
                            onChanged: (ValuesRadioButton? value) {
                              setState(() {
                                _character = value;
                              });
                            },
                          ),
                          const SizedBox(height: 24.0),
                          TimDSRadioButton(
                            value: ValuesRadioButton.b,
                            groupValue: _character,
                            type: TimDSRadioButtonTypes.black,
                            semanticsLabel: 'semantics radio b',
                            onChanged: (ValuesRadioButton? value) {
                              setState(() {
                                _character = value;
                              });
                            },
                          ), */
                        ],
                      ),
                    ),
                  ),
                ), */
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
            /* TimDSBottomBarIconsAndTexts(
              semanticsLabelTrailingButton: 'trailing',
              type: TimDSBottomBarIconsAndTextsTypes.white,
              content: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TimDSIconState(
                    type: TimDSIconStateTypes.iconBorder,
                    icon: TimDSIcons.t_icon_large,
                    semanticsLabel: 'icon state',
                  ),
                  const Text('text 1'),
                ],
              ),
              iconTrailing: TimDSIcons.arrow_chevron_right,
              onTap: () {},
            ), */
            /* TimDSBottomBarResume(
              type: TimDSBottomBarResumeTypes.buttonTrue,
              content: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'widget.topText',
                    overflow: TextOverflow.ellipsis,
                    style: TimDSTypography.paragraphS.copyWith(
                      color: context.timDSTheme.textDarker,
                    ),
                  ),
                  Text(
                    'widget.bottomText',
                    overflow: TextOverflow.ellipsis,
                    style: TimDSTypography.paragraphM.copyWith(
                      fontWeight: TimDSFontWeights.medium,
                      color: context.timDSTheme.textDarker,
                    ),
                  ),
                ],
              ),
              semanticsLabelLeadingButton: 'leading',
              //onTap: () {},
              buttonText: 'Tim Button',
              onButtonTap: () {},
            ), */
          );
          /* Scaffold(
            appBar: TimDSHeader(
              desktop: TimDSHeaderDesktop(
                logo: const TimDSIcon(TimDSIcons.logo_tim),
                semanticsLogo: 'Logo TIM',
                semanticsLabel: 'Navegação',
                focusIconMenu: _menuFocus,
                tag: const TimDSTag(
                  type: TimDSTagTypes.black,
                  text: '999999',
                  semanticsLabel: 'Seu número',
                ),
                iconMenu: const TimDSHeaderIconMenu(
                  icon: TimDSIcons.menu,
                  semanticsLabel: 'Acesso ao perfil, configurações e sair',
                ),
                onPressedLogo: () {},
              ),
              mobile: TimDSHeaderMobile(
                semanticsLogo: 'Logo TIM',
                semanticsMenu: 'Acesso ao perfil, configurações e sair',
                onIconPressed: () {},
                focusIconMenu: _menuFocus,
                tag: const TimDSTag(
                  type: TimDSTagTypes.white,
                  text: '999999',
                  semanticsLabel: 'seu número',
                ),
              ),
            ),
            body: Center(
              child: Text(
                'Body',
                style: TimDSTypography.display3XL.copyWith(
                  fontWeight: TimDSFontWeights.medium,
                ),
              ),
            ),
          ); */
        },
      ),
    );
  }

  /* Scaffold(
          appBar: TimDSAppBar(
            title: 'Data de Vencimento',
            type: TimDSAppBarTypes.white,
            leading: true,
            onPressedLeading: () {
              Navigator.pop(context);
            },
            accessibilityControlBar: TimDSAccessibilityControlBar(
              title: 'Acessibilidade',
              type: TimDSAccessibilityControlBarTypes.black,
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
          backgroundColor: context.timDSTheme.backgroundLighter,
          body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  const SizedBox(
                    height: 48.0,
                  ),
                  Text(
                    'Alterar data de vencimento',
                    style: TimDSTypography.headingXL.copyWith(
                      fontWeight: TimDSFontWeights.medium,
                      color: context.timDSTheme.textDarker,
                    ),
                  ),
                  const SizedBox(
                    height: 16.0,
                  ),
                  Text(
                    'O dia de vencimento atual das suas faturas é 07. Para alterá-lo selecione uma das opções abaixo:',
                    style: TimDSTypography.paragraphM.copyWith(
                      color: context.timDSTheme.textDark,
                    ),
                  ),
                  const SizedBox(
                    height: 40.0,
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SizedBox(
                            height: 101,
                            width: 101,
                            child: TimDSCardRecarga(
                                textOne: '01', onTap: () {}, clicked: true),
                          ),
                          const SizedBox(width: 12.0),
                          SizedBox(
                              height: 101,
                              width: 101,
                              child: TimDSCardRecarga(
                                  textOne: '07', onTap: () {})),
                          const SizedBox(width: 12.0),
                          SizedBox(
                              height: 101,
                              width: 101,
                              child: TimDSCardRecarga(
                                  textOne: '10', onTap: () {})),
                        ],
                      ),
                      const SizedBox(
                        height: 16.0,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SizedBox(
                              height: 101,
                              width: 101,
                              child: TimDSCardRecarga(
                                  textOne: '15', onTap: () {})),
                          const SizedBox(width: 12.0),
                          SizedBox(
                              height: 101,
                              width: 101,
                              child: TimDSCardRecarga(
                                  textOne: '07', onTap: () {})),
                          const SizedBox(width: 12.0),
                          SizedBox(
                              height: 101,
                              width: 101,
                              child: TimDSCardRecarga(
                                  textOne: '10', onTap: () {})),
                        ],
                      ),
                    ],
                  )
                ],
              ),
            ),
          ),
          bottomNavigationBar: TimDSBottomBarButtons(
            type: TimDSBottomBarButtonsTypes.white,
            simpleWidget: TimDSButtonPill(
              text: 'Alterar',
              type: TimDSButtonPillTypes.containedBlue,
              onPressed: () {},
            ),
          ),
        ), */

  String? _getTextOrNullOnEmpy(String text) => text.isNotEmpty ? text : null;

  TimDSStorieContentData _progressIndicatorFeedBuilder(Color? backgroundColor) {
    return TimDSStorieContentData(
      backgroundColor: backgroundColor,
      type: TimDSStorieContentType.white,
      schemas: TimDSStorieContentSchemas.solid,
      contentKit: TimDSStorieContentKit.imageText,
      // textButton: 'Lorem',
      textImage: TimDSStorieContentKitTextImage(
        title: '''Lorem ipsum dolor amet, consectetur de sit amet dolor''',
        subtitle: '''Lorem ipsum dolor amet, consectetur de sit amet dolor''',
        image: Image.asset('assets/images/Image.png'),
      ),
      // onPressed: () {},
      semanticsButton: 'semantics Button',
      semanticsButtonClose: 'semantics Button Close',
      image: const AssetImage('assets/images/fundo_tim_1.png'),
      imageText: TimDSStorieContentKitImageText(
        iconState: TimDSIconState(
          type: TimDSIconStateTypes.image,
          backgroundColor: backgroundColor,
          image: Image.asset('assets/images/logo_hbo-max.png'),
        ),
        textOne: 'Lorem ipsum dolor sit',
        textTwo: 'Lorem ipsum dolor amet, consectetur de sit amet ',
        textThree:
            '''Lorem ipsum dolor sit amet, consectetur adipiscing elit''',
      ),
    );
  }

  Widget _mainWidget(TimDSThemeExtension theme) => TimDSBottomSheet(
        type: TimDSBottomSheetTypes.arrow,
        onIconTap: () => Navigator.pop(context),
        semanticsIcon: 'Fechar',
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TimDSButtonPill(
              text: 'TIM Button',
              type: TimDSButtonPillTypes.containedBlue,
              onPressed: () {},
            ),
            _divider(theme),
            _contentExample(
              theme: theme,
              title: 'widget.title1',
              subtitle: 'widget.subtitle1',
              description: 'widget.description1',
            ),
            _divider(theme),
            _contentExample(
              theme: theme,
              title: 'widget.title2',
              subtitle: 'widget.subtitle2',
              description: 'widget.description2',
            ),
            _divider(theme),
            _contentExample(
              theme: theme,
              title: 'widget.title3',
              subtitle: 'widget.subtitle3',
              description: 'widget.description3',
            ),
          ],
        ),
      );

  Widget _divider(TimDSThemeExtension theme) => Divider(
        height: 2,
        color: theme.borderMediumLight,
      );

  Widget _contentExample({
    required TimDSThemeExtension theme,
    required String title,
    required String subtitle,
    required String description,
  }) =>
      Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 24.0,
          vertical: 32.0,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TimDSTypography.paragraphM.copyWith(
                color: theme.textDarker,
                fontWeight: TimDSFontWeights.medium,
              ),
            ),
            Text(
              subtitle,
              style: TimDSTypography.paragraphS.copyWith(
                color: theme.textDark,
                fontWeight: TimDSFontWeights.regular,
              ),
            ),
            Text(
              description,
              style: TimDSTypography.paragraphS.copyWith(
                color: theme.textDarker,
              ),
            ),
          ],
        ),
      );
}
