import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:web/web.dart' as web;
import '../../../domain/cubits/appTheme/app_theme_cubit.dart';
import '../../../l10n/app_localizations.dart';

Future<void> _openExternal(Uri uri) async {
  final bool launched = await launchUrl(
    uri,
    mode: LaunchMode.externalApplication,
  );
  if (!launched) {
    debugPrint('No se pudo abrir $uri');
  }
}

class ButtonIconSvg extends StatelessWidget {
  final Uri uri;
  final String tooltip;
  final String iconUri;
  final bool changeColor;

  const ButtonIconSvg(
      {super.key,
      required this.uri,
      required this.tooltip,
      required this.iconUri,
      this.changeColor = false});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () async {
        await _openExternal(uri);
      },
      mouseCursor: SystemMouseCursors.click,
      child: Tooltip(
          message: tooltip,
          child: !changeColor
              ? SvgPicture.asset(iconUri, width: 33)
              : BlocSelector<AppThemeCubit, AppThemeState, bool>(
                  selector: (state) => state.appTheme.isDarkMode(),
                  builder: (context, state) => SvgPicture.asset(
                    iconUri,
                    width: 33,
                    colorFilter: ColorFilter.mode(
                        state ? Colors.white : Colors.black, BlendMode.srcIn),
                  ),
                )),
    );
  }
}

class IconButtonNavigator extends StatelessWidget {
  final Uri uri;
  final Color color;
  final String tooltip;
  final String iconUri;
  final bool changeColor;

  const IconButtonNavigator(
      {super.key,
      required this.uri,
      required this.tooltip,
      required this.iconUri,
      this.changeColor = false,
      required this.color});

  bool isMobile(Size size) {
    return size.width > 0 && size.width <= 600;
  }

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.sizeOf(context);
    return BlocBuilder<AppThemeCubit, AppThemeState>(
      builder: (context, state) {
        return IconButton(
            padding: const EdgeInsets.all(12),
            iconSize: 30,
            tooltip: tooltip,
            color: color,
            onPressed: () async {
              await _openExternal(uri);
            },
            icon: SvgPicture.asset(iconUri,
                colorFilter: changeColor
                    ? ColorFilter.mode(
                        state.appTheme.isDarkMode()
                            ? Colors.white
                            : Colors.black,
                        BlendMode.srcIn,
                      )
                    : null,
                width: isMobile(size) ? 35 : 50));
      },
    );
  }
}

class ButtonSelect extends StatelessWidget {
  final Function onPressed;
  final bool isSelect;
  final String title;
  const ButtonSelect(
      {super.key,
      required this.onPressed,
      required this.isSelect,
      required this.title});

  @override
  Widget build(BuildContext context) {
    return BlocSelector<AppThemeCubit, AppThemeState, bool>(
      selector: (state) => state.appTheme.isDarkMode(),
      builder: (context, state) {
        return ElevatedButton(
            style: ButtonStyle(
                backgroundColor: WidgetStateProperty.resolveWith<Color>(
                    (Set<WidgetState> states) {
                  if (isSelect) {
                    return Colors.blueAccent.withValues(alpha: 0.8);
                  }
                  return state ? Colors.white70 : Colors.grey.shade100;
                }),
                foregroundColor:
                    WidgetStateProperty.resolveWith<Color>((Set states) {
                  if (states.contains(WidgetState.selected)) {
                    return Colors.white;
                  }
                  return Colors.black87;
                }),
                overlayColor: WidgetStateProperty.resolveWith<Color>(
                    (states) => Colors.black12),
                shape: WidgetStateProperty.all(RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)))),
            onPressed: () => onPressed(),
            child: Container(
                alignment: Alignment.center,
                width: 90,
                height: 40,
                child: AutoSizeText(title, maxLines: 1)));
      },
    );
  }
}

class ButtonDownloadPdf extends StatelessWidget {
  const ButtonDownloadPdf({super.key});
  void downloadFile() => web.window.open(
      'assets/assets/pdf/Curriculum_Alejandro_Aguilar_Alba.pdf', '_blank');

  @override
  Widget build(BuildContext context) {
    final AppLocalizations locale = AppLocalizations.of(context)!;
    final Size size = MediaQuery.sizeOf(context);
    return ElevatedButton(
        onPressed: () => downloadFile(),
        style: ElevatedButton.styleFrom(
            foregroundColor: Colors.white,
            backgroundColor: Colors.blue,
            shadowColor: Colors.blueAccent,
            elevation: 5,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20.0)),
            padding: EdgeInsets.symmetric(
                horizontal: size.width * 0.01, vertical: size.height * 0.01)),
        child: AutoSizeText(locale.downloadCV,
            maxLines: 1, style: Theme.of(context).textTheme.labelLarge));
  }
}

class ButtonSentEmail extends StatefulWidget {
  final bool isDesactivate;
  final VoidCallback sendEmail;

  const ButtonSentEmail(
      {super.key, required this.isDesactivate, required this.sendEmail});

  @override
  State<ButtonSentEmail> createState() => _ButtonSentEmailState();
}

class _ButtonSentEmailState extends State<ButtonSentEmail> {
  bool _hovered = false;

  void _setHovered(bool value) {
    if (widget.isDesactivate || _hovered == value) return;
    setState(() => _hovered = value);
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations locale = AppLocalizations.of(context)!;
    final bool isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final Color background = widget.isDesactivate
        ? (isDarkMode ? Colors.grey.withValues(alpha: 0.2) : Colors.grey)
        : _hovered
            ? Colors.lightBlueAccent
            : Colors.blueAccent;

    return MouseRegion(
        cursor: widget.isDesactivate
            ? SystemMouseCursors.basic
            : SystemMouseCursors.click,
        onEnter: (event) => _setHovered(true),
        onExit: (event) => _setHovered(false),
        child: Material(
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(10),
            child: InkWell(
                borderRadius: BorderRadius.circular(10),
                onTap: widget.isDesactivate ? null : widget.sendEmail,
                child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    curve: Curves.easeOutCubic,
                    width: 120,
                    height: 40,
                    decoration: BoxDecoration(
                        color: background,
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.blueAccent
                                .withValues(alpha: _hovered ? 0.45 : 0.2),
                            blurRadius: _hovered ? 12 : 4,
                            offset: Offset(0, _hovered ? 6 : 2),
                          )
                        ]),
                    alignment: Alignment.center,
                    child: Text(
                      locale.sendEmail,
                      style: const TextStyle(color: Colors.white),
                    )))));
  }
}

class ButtonNavigation extends StatelessWidget {
  final Uri uri;
  final String urlSvg;
  const ButtonNavigation({super.key, required this.uri, required this.urlSvg});
  @override
  Widget build(BuildContext context) {
    return ButtonNavigationAction(
      callbackAction: () async {
        await _openExternal(uri);
      },
      urlSvg: urlSvg,
    );
  }
}

class ButtonNavigationAction extends StatelessWidget {
  final VoidCallback callbackAction;
  final String urlSvg;
  const ButtonNavigationAction(
      {super.key, required this.callbackAction, required this.urlSvg});
  @override
  Widget build(BuildContext context) {
    return SizedBox(
        width: 80,
        height: 45,
        child: ElevatedButton(
            style: ElevatedButton.styleFrom(
                backgroundColor:
                    Colors.blueGrey.shade700.withValues(alpha: 0.7),
                shadowColor: Colors.blueGrey.shade700,
                elevation: 5,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10))),
            onPressed: callbackAction,
            child: SvgPicture.asset(urlSvg,
                width: 35,
                colorFilter:
                    const ColorFilter.mode(Colors.white, BlendMode.srcIn))));
  }
}
