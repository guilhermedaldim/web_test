import 'package:flutter/material.dart';
import 'package:tim_ds/design_system/design_system.dart';

class TrackingPage extends StatefulWidget {
  const TrackingPage({super.key});

  @override
  State<TrackingPage> createState() => _TrackingPageState();
}

class _TrackingPageState extends State<TrackingPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const TimDSAppBar(title: 'TIM DS', type: TimDSAppBarTypes.blue),
      backgroundColor: context.timDSTheme.backgroundLighter,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            children: [
              const TimDSTracking(
                type: TimDSTrackingType.positive,
                pointScheme: TimDSTrackingPointScheme.startPoint,
                title: 'Fechado',
                description:
                    'Olá OSVALDO RICARDO DOS SANTOS, concluímos o tratamento da sua solicitação.',
              ),
              const TimDSTracking(
                type: TimDSTrackingType.unvisited,
                pointScheme: TimDSTrackingPointScheme.midPoint,
                title: 'Lorem ipsum dolor 09/10/2025 às 08:30',
                description:
                    'Olá Osvaldo, tentei contato com você, mas sem sucesso. Vou te ligar novamente pelo (11) 938473829 (esse número não recebe chamadas).',
              ),
              const TimDSTracking(
                type: TimDSTrackingType.unvisited,
                pointScheme: TimDSTrackingPointScheme.midPoint,
                title:
                    '07/10/2025 às 08:30 Lorem ipsum Lorem ipsum Lorem ipsum Lorem ipsum Lorem ipsum Lorem ipsum',
                description:
                    'Solicitação enviada para um Consultor especializado que fará contato com vc em até 24h',
              ),
              TimDSTracking(
                type: TimDSTrackingType.unvisited,
                pointScheme: TimDSTrackingPointScheme.endPoint,
                title:
                    'Lorem ipsum dolor sit amet consectetur adipiscing elit sed do',
                description:
                    'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam',
                statusMore: true,
                textButton: 'Mais histórico',
                onPressed: () {},
              ),
            ],
          ),
        ),
      ),
    );
  }
}
