import 'package:flutter/material.dart';
import 'package:tim_ds/design_system/design_system.dart';

class StoriesPage extends StatefulWidget {
  final TimDSStorieContentSchemas schemas;
  final TimDSStorieContentType type;
  final TimDSStorieContentKit contentKit;
  final double opacity;
  final String storieText;
  final String storieTag;
  final String buttonText;
  final bool textButton;
  final bool showUnseen;

  const StoriesPage({
    super.key,
    required this.type,
    required this.schemas,
    required this.contentKit,
    required this.opacity,
    required this.storieText,
    required this.storieTag,
    required this.showUnseen,
    required this.buttonText,
    required this.textButton,
  });

  @override
  State<StoriesPage> createState() => _StoriesPageState();
}

class _StoriesPageState extends State<StoriesPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.timDSTheme.backgroundLighter,
      body: Column(
        children: [
          const SizedBox(height: 100),
          SizedBox(
            height: 100,
            child: TimDSStoriesGroup(
              horizontalPadding: 24,
              items: [
                TimDSStoriesItemData(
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
                  image: const AssetImage('assets/images/ifood.png'),
                  unseen: widget.showUnseen,
                  title: _getTextOrNullOnEmpy(widget.storieText),
                  tagText: _getTextOrNullOnEmpy(widget.storieTag),
                ),
                TimDSStoriesItemData(
                  content: [
                    _progressIndicatorFeedBuilder(
                      context.timDSTheme.textDarker,
                    ),
                    _progressIndicatorFeedBuilder(null),
                    _progressIndicatorFeedBuilder(
                      context.timDSTheme.textDarker,
                    ),
                  ],
                  image: const AssetImage('assets/images/uber.png'),
                  unseen: true,
                  title: _getTextOrNullOnEmpy(widget.storieText),
                  tagText: _getTextOrNullOnEmpy(widget.storieTag),
                ),
                TimDSStoriesItemData(
                  content: [
                    _progressIndicatorFeedBuilder(null),
                    _progressIndicatorFeedBuilder(null),
                    _progressIndicatorFeedBuilder(null),
                  ],
                  image: const AssetImage('assets/images/prime_video.png'),
                  unseen: widget.showUnseen,
                  title: _getTextOrNullOnEmpy(widget.storieText),
                  tagText: null,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String? _getTextOrNullOnEmpy(String text) => text.isNotEmpty ? text : null;

  TimDSStorieContentData _progressIndicatorFeedBuilder(Color? backgroundColor) {
    return TimDSStorieContentData(
      backgroundColor: backgroundColor,
      type: widget.type,
      schemas: widget.schemas,
      contentKit: widget.contentKit,
      textButton: widget.textButton ? widget.buttonText : null,
      textImage: TimDSStorieContentKitTextImage(
        title: '''Lorem ipsum dolor amet, consectetur de sit amet dolor''',
        subtitle: '''Lorem ipsum dolor amet, consectetur de sit amet dolor''',
        image: Image.asset('assets/images/Image.png'),
      ),
      onPressed: () {},
      semanticsButton: 'semantics Button',
      semanticsButtonClose: 'semantics Button Close',
      image: widget.type == TimDSStorieContentType.black
          ? const AssetImage('assets/images/banner.png')
          : const AssetImage('assets/images/fundo_mulher.png'),
      imageText: TimDSStorieContentKitImageText(
        iconState: TimDSIconState(
          type: TimDSIconStateTypes.image,
          image: Image.asset('assets/images/logo_hbo-max.png'),
        ),
        textOne: 'Lorem ipsum dolor sit',
        textTwo: 'Lorem ipsum dolor amet, consectetur de sit amet dolor',
        textThree:
            '''Lorem ipsum dolor sit amet, consectetur adipiscing elit''',
      ),
      opacity: widget.opacity,
    );
  }
}
