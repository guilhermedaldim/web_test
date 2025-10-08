import 'package:flutter/material.dart';
import 'package:pointer_interceptor/pointer_interceptor.dart';
import 'package:tim_ds/design_system/design_system.dart';

class Captcha extends StatefulWidget {
  const Captcha({super.key});

  @override
  State<Captcha> createState() => _CaptchaState();
}

class _CaptchaState extends State<Captcha> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: const TimDSAppBar(title: 'TIM DS', type: TimDSAppBarTypes.blue),
      backgroundColor: context.timDSTheme.backgroundLighter,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: TimDSButtonPill(
            text: 'Abrir BottomSheet',
            type: TimDSButtonPillTypes.containedWhite,
            onPressed: () => showModalBottomSheet(
              context: context,
              barrierColor: context.timDSTheme.surfaceFillDarker70,
              isScrollControlled: true,
              backgroundColor: TimDSColors.transparent,
              //clipBehavior: Clip.hardEdge,
              enableDrag: true,
              shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(44),
                ),
              ),
              useSafeArea: true,
              builder: (context) => PointerInterceptor(
                child: TimDSBottomSheet(
                  type: TimDSBottomSheetTypes.close,
                  onIconTap: () => Navigator.pop(context),
                  //maxHeight: double.infinity,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        TimDSIcon(
                          TimDSIcons.info,
                          color: context.timDSTheme.textNegative,
                        ),
                        const SizedBox(height: 16.0),
                        Text(
                          'Tim Ads',
                          textAlign: TextAlign.center,
                          style: TimDSTypography.headingL.copyWith(
                            fontWeight: TimDSFontWeights.medium,
                          ),
                        ),
                        const SizedBox(height: 16.0),
                        const Text(
                          '''Quer receber oportunidades que combinam com você? Utilizamos o seu número de telefone, geolocalização, relação de apps instalados no seu aparelho e dados coletados automaticamnte para personalização, geração de relatórios não individualizados, envio de ofertas e campanhas publicitárias dos nossos parceiros comerciais e para aprimorar as plataformas e ofertas TIM. Esta oferta é opcional e você poderá entrar e sair quando quiser.''',
                          style: TimDSTypography.paragraphM,
                          textAlign: TextAlign.center,
                        ),
                        /* const SizedBox(
                          height: 24.0,
                        ), */
                        /* Container(
                          color: Colors.red,
                          height: 82.0,
                          width: double.maxFinite,
                          child: const Text('captcha'),
                        ),
                        Container(
                          color: Colors.amber,
                          height: 32.0,
                          child: const Text('captcha som e refrash'),
                        ),
                        const SizedBox(
                          height: 32.0,
                        ),
                        TimDSInputForm(
                          //key: GlobalKey<FormState>(),
                          //autofocus: true,
                          //controller: _controller,
                          //focusNode: focusInput,
                          type: TimDSInputFormTypes.black,
                          labelText: 'Caracteres da imagem',
                          hintText: 'Digite os caracteres',
                          errorMessage: 'E-mail inválido!',
                          helperText:
                              'Esse procedimento garante a segurança de envio',
                          onChanged: (value) {},
                          onFieldSubmitted: (p0) {
                            // FocusScope.of(context).unfocus();
                          },
                          onEditingComplete: () {},
                        ),
                        const SizedBox(
                          height: 24.0,
                        ),
                        TimDSBottomBarButtons(
                          type: TimDSBottomBarButtonsTypes.white,
                          simpleWidget: TimDSButtonPill(
                            type: TimDSButtonPillTypes.containedBlue,
                            text: 'Enviar',
                            onPressed: () {},
                          ),
                          border: false,
                        ) */
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ignore: unused_element
  Widget _mainWidget(TimDSThemeExtension theme) => TimDSBottomSheet(
        type: TimDSBottomSheetTypes.close,
        onIconTap: () => Navigator.pop(context),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Center(
                child: Text(
                  'Digite os caracteres abaixo novo',
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(
                height: 32.0,
              ),
              Container(
                color: Colors.red,
                height: 80.0,
                width: double.maxFinite,
                child: const Text('captcha'),
              ),
              Container(
                color: Colors.amber,
                height: 80.0,
                child: const Text('captcha som e refrash'),
              ),
              const Text('Caracteres da imagem'),
              TimDSInputForm(
                //key: GlobalKey<FormState>(),
                //autofocus: true,
                //controller: _controller,
                //focusNode: focusInput,
                type: TimDSInputFormTypes.black,
                labelText: 'widget.labelText',
                hintText: 'widget.hintText',
                errorMessage: 'E-mail inválido!',
                helperText: 'Esse procedimento garante a segurança de envio',
                onChanged: (value) {},
                onFieldSubmitted: (p0) {
                  // FocusScope.of(context).unfocus();
                },
                onEditingComplete: () {},
              ),
              const SizedBox(
                height: 24.0,
              ),
              TimDSButtonPill(
                type: TimDSButtonPillTypes.containedBlue,
                text: 'Enviar',
                onPressed: () {},
              ),
              const SizedBox(
                height: 24,
              ),
            ],
          ),
        ),
      );
}
