import 'package:animated_background/animated_background.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../data/dataSource/certificate_data.dart';
import '../utils/calculate_size.dart';
import '../widgets/common/page_ticker.dart';

class CertificatePage extends StatefulWidget {
  final Certificate certificate;

  const CertificatePage({super.key, required this.certificate});

  @override
  State<CertificatePage> createState() => _CertificatePageState();
}

class _CertificatePageState extends State<CertificatePage>
    with SingleTickerProviderStateMixin {
  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.sizeOf(context);
    final bool reduceMotion =
        MediaQuery.maybeOf(context)?.disableAnimations ?? false;
    final bool showBackground = !reduceMotion && !CalculateSize.isMobile(size);

    return PageTicker(
      child: Title(
        title: '${widget.certificate.title} | Alejandro Aguilar Alba',
        color: Colors.black,
        child: Scaffold(
            appBar: AppBar(
              leading: IconButton(
                onPressed: () =>
                    context.canPop() ? context.pop() : context.go('/'),
                icon: const Icon(Icons.arrow_back_rounded),
              ),
              title: Text(
                widget.certificate.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            body: Stack(children: [
              if (showBackground)
                Positioned.fill(
                    child: AnimatedBackground(
                        behaviour: RandomParticleBehaviour(
                            paint: Paint(),
                            options: const ParticleOptions(
                                baseColor: Colors.orange,
                                opacityChangeRate: 0.30,
                                spawnMinSpeed: 20.0,
                                spawnMaxSpeed: 30.0,
                                spawnMinRadius: 7.0,
                                spawnMaxRadius: 30.0,
                                particleCount: 6)),
                        vsync: this,
                        child: const SizedBox.expand())),
              RepaintBoundary(
                child: InteractiveViewer(
                  panEnabled: true,
                  minScale: 1,
                  maxScale: 10,
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    alignment: Alignment.center,
                    child: Image.asset(
                      widget.certificate.urlImg,
                      height: size.height * 0.8,
                      cacheWidth: (size.width * 2).round().clamp(800, 2400),
                      filterQuality: FilterQuality.medium,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
              ),
            ])),
      ),
    );
  }
}
