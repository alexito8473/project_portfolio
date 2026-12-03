import 'package:flutter/material.dart';

class FooterWidget extends StatelessWidget {
  const FooterWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.sizeOf(context);
    final ThemeData theme = Theme.of(context);
    final bool isDarkMode = theme.brightness == Brightness.dark;
    return SliverToBoxAdapter(
        child: Container(
            color: isDarkMode ? Colors.grey.shade900 : Colors.grey.shade200,
            margin: const EdgeInsets.only(top: 80),
            height: 80,
            width: size.width,
            alignment: Alignment.center,
            child: Text("©${DateTime.now().year} Alejandro Aguilar",
                style: TextStyle(fontSize: 25, color: theme.colorScheme.onSurface))));
  }
}
