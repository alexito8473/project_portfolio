import 'package:animated_background/animated_background.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import '../utils/calculate_size.dart';
import '../widgets/header/header_widegt.dart';

class HomeScreen extends StatelessWidget {
  final ScrollController scrollController;
  final List<Widget> listWidgetHome;
  final ParticleOptions particleOptions;
  final Function scrollNavigation;
  final TickerProvider vsync;
  final ValueListenable<bool> changeTop;
  final ValueListenable<bool> moveTop;
  final ValueListenable<bool> isActiveMove;
  final ValueListenable<Offset> mousePosition;
  final void Function(PointerHoverEvent event) onHover;
  final Function? reset;
  final Function onDoubleTap;

  const HomeScreen(
      {super.key,
      required this.scrollController,
      required this.listWidgetHome,
      required this.scrollNavigation,
      required this.vsync,
      required this.changeTop,
      required this.moveTop,
      required this.isActiveMove,
      required this.mousePosition,
      required this.onHover,
      required this.reset,
      required this.onDoubleTap,
      required this.particleOptions});

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.sizeOf(context);
    final bool isMobile = CalculateSize.isMobile(size);
    final bool reduceMotion =
        MediaQuery.maybeOf(context)?.disableAnimations ?? false;
    final Listenable appBarListenable =
        Listenable.merge([mousePosition, moveTop, isActiveMove, changeTop]);

    final content = MouseRegion(
        onHover: onHover,
        child: Stack(children: [
          Positioned.fill(
              child: CustomScrollView(
                  controller: scrollController,
                  physics: const RangeMaintainingScrollPhysics(),
                  slivers: listWidgetHome)),
          ListenableBuilder(
              listenable: appBarListenable,
              builder: (context, child) {
                final Offset position = mousePosition.value;
                final bool isMoved = moveTop.value;
                final bool isActive = isActiveMove.value;
                return Positioned(
                    top: position.dy,
                    left: position.dx,
                    right: isMoved || isActive ? null : 0,
                    child: CustomAppBar(
                        changeScroll: (value) => scrollNavigation(value),
                        changeTop: changeTop.value,
                        reset: isActive ? reset : null,
                        onDoubleTap: onDoubleTap,
                        canNotTapButton: isMoved));
              })
        ]));

    final Widget isolatedContent = RepaintBoundary(child: content);

    return Material(
        child: isMobile || reduceMotion
            ? isolatedContent
            : AnimatedBackground(
                behaviour: RandomParticleBehaviour(
                    paint: Paint(), options: particleOptions),
                vsync: vsync,
                child: isolatedContent));
  }
}
