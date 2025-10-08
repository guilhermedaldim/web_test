import 'package:flutter/material.dart';
import 'package:tim_ds/design_system/design_system.dart';

class EducationPage extends StatefulWidget {
  const EducationPage({super.key});

  @override
  State<EducationPage> createState() => _EducationPageState();
}

class _EducationPageState extends State<EducationPage> {
  List<Widget> content = [];

  @override
  void initState() {
    content = List.generate(
      5,
      (index) => Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: index % 2 == 0
                ? const AssetImage('assets/images/fundo_netflix.png')
                : const AssetImage('assets/images/fundo_rainha.png'),
            fit: BoxFit.cover,
          ),
        ),
      ),
    );

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          TimDSProgressIndicatorFeed(
            type: TimDSProgressIndicatorFeedTypes.white,
            items: content,
          ),
        ],
      ),
    );
  }
}
