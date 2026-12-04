import 'package:flutter/material.dart';

/// Pausa los tickers de una página cuando deja de ser la ruta activa.
///
/// Evita que fondos animados, Lottie o controladores infinitos sigan
/// consumiendo CPU mientras otra página los cubre.
class PageTicker extends StatelessWidget {
  const PageTicker({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final ModalRoute<Object?>? route = ModalRoute.of(context);
    return TickerMode(enabled: route?.isCurrent ?? true, child: child);
  }
}
