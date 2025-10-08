import 'package:flutter/material.dart';
import 'package:tim_ds/design_system/design_system.dart';

class ChatBubblesPage extends StatefulWidget {
  const ChatBubblesPage({super.key});

  @override
  State<ChatBubblesPage> createState() => _ChatBubblesPageState();
}

class _ChatBubblesPageState extends State<ChatBubblesPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const TimDSAppBar(title: 'TIM DS', type: TimDSAppBarTypes.blue),
      backgroundColor: context.timDSTheme.backgroundLighter,
      body: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TimDSChatBubbles(
              type: TimDSChatBubblesTypes.receiverAudio,
              icon: TimDSIcons.music_player_play,
              duration: '00:12',
              content: Row(
                children: [
                  Image.asset(
                    fit: BoxFit.cover,
                    color: context.timDSTheme.textDarker,
                    height: 30,
                    'assets/images/tim_ds.png',
                  )
                ],
              ),
              onPressed: () {},
              text: 'Lorem ipsum',
              semanticsLabel: 'tim chat label',
              semanticsText: 'tim chat text',
            ),
            const SizedBox(height: 8.0),
            TimDSChatBubbles(
              type: TimDSChatBubblesTypes.receiver,
              icon: TimDSIcons.music_player_play,
              duration: '00:12',
              content: Row(
                children: [
                  Image.asset(
                    fit: BoxFit.cover,
                    color: context.timDSTheme.textDarker,
                    height: 30,
                    'assets/images/tim_ds.png',
                  )
                ],
              ),
              onPressed: () {},
              text: 'Lorem ipsum',
            ),
            const SizedBox(height: 8.0),
            TimDSChatUserBubbles(
              type: TimDSChatUserBubblesTypes.senderAudio,
              icon: TimDSIcons.music_player_play,
              scheme: TimDSChatUserBubblesSchemes.failed,
              duration: '00:12',
              content: Row(
                children: [
                  Image.asset(
                    fit: BoxFit.cover,
                    color: context.timDSTheme.textDarker,
                    'assets/images/tim_ds.png',
                    height: 30,
                  )
                ],
              ),
              onPlayPressed: () {
                //print('onPlayPressed');
              },
              onRefreshPressed: () {
                //print('onRefreshPressed');
              },
              text: ' Lorem ipsum',
              semanticsLabel: 'user chat label',
              semanticsText: 'user chat text',
            ),
            const SizedBox(height: 8.0),
            TimDSChatUserBubbles(
              type: TimDSChatUserBubblesTypes.sender,
              icon: TimDSIcons.music_player_play,
              scheme: TimDSChatUserBubblesSchemes.sended,
              duration: '00:12',
              /* content: Row(
                children: [
                  Image.asset(
                    fit: BoxFit.cover,
                    color: context.timDSTheme.textDarker,
                    'assets/images/tim_ds.png',
                    height: 30,
                  )
                ],
              ), */
              onPlayPressed: () {
                //print('onPlayPressed');
              },
              // onRefreshPressed: () {
              //   print('onRefreshPressed');
              // },
              text: ' Lorem ipsum',
            ),
            const SizedBox(height: 8.0),
            TimDSFlag(
              text: 'text',
              type: TimDSFlagTypes.black,
              onPressed: () {},
            )
          ],
        ),
      ),
    );
  }
}
