import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:tim_ds/design_system/design_system.dart';

/* class CatpchaPage extends StatefulWidget {
  const CatpchaPage({super.key});

  @override
  State<CatpchaPage> createState() => _CatpchaPageState();
}

class _CatpchaPageState extends State<CatpchaPage> {
  final _controller = TextEditingController();
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _controller.addListener(_scrollToEnd);
  }

  @override
  void dispose() {
    _controller.removeListener(_scrollToEnd);
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToEnd() {
    if (_controller.text.isEmpty) {
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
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
              barrierColor: TimDSColorsOpacity(
                color: TimDSColors.neutralBlack,
                opacity: 0.7,
              ),
              isScrollControlled: true,
              backgroundColor: TimDSColors.transparent,
              builder: (_) => _mainWidget(context.timDSTheme),
            ),
          ),
        ),
      ),
    );
  }

  Widget _mainWidget(TimDSThemeExtension theme) => GestureDetector(
        onTap: () {
          // FocusScope.of(context).unfocus();
        },
        child: TimDSBottomSheet(
          type: TimDSBottomSheetTypes.close,
          onIconTap: () => Navigator.pop(context),
          child: Padding(
            padding: EdgeInsets.only(
              left: 24.0,
              right: 24.0,
              //bottom: MediaQuery.of(context).viewInsets.bottom,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Center(
                  child: Text(
                    'Digite os caracteres abaixo',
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
                  controller: _controller,
                  type: TimDSInputFormTypes.black,
                  labelText: 'widget.labelText',
                  hintText: 'widget.hintText',
                  errorMessage: 'E-mail inválido!',
                  helperText: 'Esse procedimento garante a segurança de envio',
                  onChanged: (value) {},
                  onFieldSubmitted: (p0) {},
                  onEditingComplete: () {
                    print('click onEditingComplete');
                  },
                ),
                //TextFormField(),
                const SizedBox(
                  height: 24.0,
                ),
                TimDSButtonPill(
                  type: TimDSButtonPillTypes.containedBlue,
                  text: 'Enviar',
                  onPressed: () {},
                ),
                const SizedBox(
                  height: 24.0,
                ),
              ],
            ),
          ),
        ),
      );
} */

class CaptchaPage1 extends StatefulWidget {
  const CaptchaPage1({super.key});

  @override
  State<CaptchaPage1> createState() => _CaptchaPage1State();
}

class _CaptchaPage1State extends State<CaptchaPage1> {
  final _controller = TextEditingController();
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _controller.addListener(() {
      _scrollToEnd();
    });
  }

  @override
  void dispose() {
    _controller.removeListener(_scrollToEnd);
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToEnd() {
    /* _scrollController.animateTo(
      _scrollController.position.maxScrollExtent,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
    ); */
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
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
              barrierColor: TimDSColors.neutralBlack.timDSOpacity(0.7),
              isScrollControlled: true,
              backgroundColor: TimDSColors.transparent,
              builder: (_) => _mainWidget(context.timDSTheme),
            ),
          ),
        ),
      ),
    );
  }

  Widget _mainWidget(TimDSThemeExtension theme) => GestureDetector(
        onTap: () {
          // FocusScope.of(context).unfocus();
        },
        child: TimDSBottomSheet(
          type: TimDSBottomSheetTypes.close,
          onIconTap: () => Navigator.pop(context),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: SingleChildScrollView(
              controller: _scrollController,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Center(
                    child: Text(
                      'Digite os caracteres abaixo',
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
                    key: GlobalKey<FormState>(),
                    controller: _controller,
                    type: TimDSInputFormTypes.black,
                    labelText: 'widget.labelText',
                    hintText: 'widget.hintText',
                    errorMessage: 'E-mail inválido!',
                    helperText:
                        'Esse procedimento garante a segurança de envio',
                    onChanged: (value) {},
                    onFieldSubmitted: (p0) {
                      if (kDebugMode) {
                        print('click');
                      }
                      // FocusScope.of(context).unfocus();
                    },
                    onEditingComplete: () {
                      if (kDebugMode) {
                        print('click onEditingComplete');
                      }
                    },
                  ),
                  const SizedBox(
                    height: 24.0,
                  ),
                  TimDSButtonPill(
                    type: TimDSButtonPillTypes.containedBlue,
                    text: 'Enviar',
                    onPressed: () {},
                  ),
                  SizedBox(
                    height: 24.0,
                  ),
                ],
              ),
            ),
          ),
        ),
      );
}
