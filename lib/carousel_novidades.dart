import 'package:flutter/material.dart';
import 'package:tim_ds/design_system/design_system.dart';

class CarouselNovidadesPage extends StatefulWidget {
  const CarouselNovidadesPage({super.key});

  @override
  State<CarouselNovidadesPage> createState() => _CarouselNovidadesPageState();
}

class _CarouselNovidadesPageState extends State<CarouselNovidadesPage> {
  List<ImageProvider> imagesBG = [
    Image.network(
            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQojXE4i3KG9nahFjujWg_42FreXxB_7jY_ew&s')
        .image,
    Image.network(
      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ-p4pF6t2O-gmvXu4t7pRSiQOYJd71znG_pg&s',
    ).image,
    Image.network(
      'https://storage.googleapis.com/fc-freepik-pro-rev1-eu-static/ai-styles-landings/photo/people.jpg?h=1280',
    ).image,
    Image.network(
      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQH2y7nIx9pJ-BC568dQtGDWEZ32RbduScvpw&s',
    ).image,
    Image.network(
      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRxyqkbcN1_-aySWwmAVgmu8XkBkNWMGFUAHw&s',
    ).image,
    Image.network(
      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS_myk1M9LyGmYXgHo_ocq6_a75kuPYJe_AIw&s',
    ).image,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TimDSAppBar(
        type: TimDSAppBarTypes.white,
        title: 'Carousel Novidades',
      ),
      body: SizedBox(
        width: 940.0,
        child: Padding(
          padding: EdgeInsets.only(top: 40.0, left: 24.0, right: 24.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 16.0,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 24.0),
                  child: Text(
                    'Novidades para você',
                    style: TimDSTypography.displayXL.copyWith(
                      fontWeight: TimDSFontWeights.medium,
                    ),
                  ),
                ),
                TimDSCarouselSteps(
                  schemas: TimDSCarouselStepsSchemas.static,
                  height: 280.0,
                  carouselSlideType: TimDSCarouselSlideTypes.white,
                  gap: 24,
                  viewportFraction: context.timDSIsWeb ? 0.5 : 0.8,
                  items: List.generate(6, (i) => item(i)),
                  onPageChanged: (index) {
                    print('onPageChanged $index');
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  TimDSCarouselStepsChildren item(int index) {
    return TimDSCarouselStepsChildren(
      content: Padding(
        padding: const EdgeInsets.only(left: 16.0),
        child: TimDSCardMedia(
          aspectRatio: TimDSCardMediaAspectRatio.fourByTwo,
          padding: EdgeInsets.zero,
          image: DecorationImage(
            image: imagesBG[index],
            fit: BoxFit.cover,
          ),
          onTagging: () {
            //print('tag $index');
          },
        ),
      ),
    );
  }
}
