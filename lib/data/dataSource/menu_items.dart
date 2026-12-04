import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../l10n/app_localizations.dart';

enum MenuItems {
  EXPERIENCE,
  CERTIFICATE,
  PROJECT,
  KNOWLEDGE,
  ABOUT_ME,
  CONTACT_ME;

  String getTitle(AppLocalizations locale) {
    switch (this) {
      case MenuItems.ABOUT_ME:
        return locale.aboutMe;
      case MenuItems.KNOWLEDGE:
        return locale.knowledge;
      case MenuItems.EXPERIENCE:
        return locale.experience;
      case MenuItems.PROJECT:
        return locale.projects;
      case MenuItems.CONTACT_ME:
        return locale.contact_me;
      case MenuItems.CERTIFICATE:
        return locale.certificate;
    }
  }

  StatelessWidget getIcon({double size = 25}) {
    switch (this) {
      case MenuItems.ABOUT_ME:
        return Icon(Icons.person, size: size);
      case MenuItems.KNOWLEDGE:
        return _MenuSvgIcon(asset: 'assets/svg/languageCode.svg', size: size);
      case MenuItems.EXPERIENCE:
        return Icon(Icons.computer, size: size);
      case MenuItems.PROJECT:
        return _MenuSvgIcon(asset: 'assets/svg/project.svg', size: size);
      case MenuItems.CONTACT_ME:
        return Icon(Icons.contact_page, size: size);
      case MenuItems.CERTIFICATE:
        return _MenuSvgIcon(asset: 'assets/svg/certificate.svg', size: size);
    }
  }

  Widget buildItem(BuildContext context) => Row(
        children: [
          getIcon(),
          const SizedBox(width: 5),
          Expanded(
            child: Text(
              getTitle(AppLocalizations.of(context)!),
              style: Theme.of(context)
                  .textTheme
                  .labelMedium
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
          ),
        ],
      );
}

class _MenuSvgIcon extends StatelessWidget {
  const _MenuSvgIcon({required this.asset, required this.size});

  final String asset;
  final double size;

  @override
  Widget build(BuildContext context) {
    final Color color =
        IconTheme.of(context).color ?? Theme.of(context).colorScheme.onSurface;
    return SvgPicture.asset(
      asset,
      width: size,
      height: size,
      colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
    );
  }
}
