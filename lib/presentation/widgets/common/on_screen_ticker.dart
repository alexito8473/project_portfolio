import 'package:flutter/material.dart';

/// Activa o pausa un ticker según si el widget está dentro del viewport.
///
/// Está pensado para animaciones decorativas que no necesitan seguir
/// ejecutándose cuando el usuario ha hecho scroll y ya no se ven.
class OnScreenTicker extends StatefulWidget {
  const OnScreenTicker({
    super.key,
    required this.child,
    this.preloadExtent = 200,
  });

  final Widget child;
  final double preloadExtent;

  @override
  State<OnScreenTicker> createState() => _OnScreenTickerState();
}

class _OnScreenTickerState extends State<OnScreenTicker> {
  ScrollPosition? _scrollPosition;
  bool _visible = true;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final ScrollPosition? position = Scrollable.maybeOf(context)?.position;
    if (position != _scrollPosition) {
      _scrollPosition?.removeListener(_checkVisibility);
      _scrollPosition = position;
      _scrollPosition?.addListener(_checkVisibility);
    }

    WidgetsBinding.instance.addPostFrameCallback((_) => _checkVisibility());
  }

  void _checkVisibility() {
    if (!mounted) return;

    final RenderObject? renderObject = context.findRenderObject();
    if (renderObject is! RenderBox || !renderObject.hasSize) return;

    final Size screen = MediaQuery.sizeOf(context);
    final Offset origin = renderObject.localToGlobal(Offset.zero);
    final Rect rect = origin & renderObject.size;
    final Rect viewport = Rect.fromLTWH(
      -screen.width,
      -widget.preloadExtent,
      screen.width * 3,
      screen.height + widget.preloadExtent * 2,
    );

    final bool visible = rect.overlaps(viewport);
    if (visible != _visible) {
      setState(() => _visible = visible);
    }
  }

  @override
  void dispose() {
    _scrollPosition?.removeListener(_checkVisibility);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TickerMode(enabled: _visible, child: widget.child);
  }
}
