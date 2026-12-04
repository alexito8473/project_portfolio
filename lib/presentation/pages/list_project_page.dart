import 'package:animated_background/animated_background.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:go_router/go_router.dart';
import 'package:proyect_porfolio/presentation/utils/calculate_size.dart';

import '../../data/dataSource/project_data.dart';
import '../../domain/cubits/appTheme/app_theme_cubit.dart';
import '../../l10n/app_localizations.dart';
import '../widgets/common/page_ticker.dart';
import '../widgets/header/header_widegt.dart';
import '../widgets/project/project_widget.dart';

class ListProjectPage extends StatefulWidget {
  const ListProjectPage({super.key});

  @override
  State<ListProjectPage> createState() => _ListProjectPageState();
}

class _ListProjectPageState extends State<ListProjectPage>
    with SingleTickerProviderStateMixin {
  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.sizeOf(context);
    final bool isMobile = CalculateSize.isMobile(size);
    final bool reduceMotion =
        MediaQuery.maybeOf(context)?.disableAnimations ?? false;
    return BlocBuilder<AppThemeCubit, AppThemeState>(builder: (context, state) {
      final Widget grid = MasonryGridView.builder(
          gridDelegate: const SliverSimpleGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: 500),
          addRepaintBoundaries: true,
          itemCount: ProjectRelease.values.length,
          mainAxisSpacing: size.height * 0.01,
          crossAxisSpacing: size.width * 0.01,
          padding: EdgeInsets.only(
              left: size.width * 0.08,
              right: size.width * 0.08,
              top: size.height * 0.15),
          itemBuilder: (context, index) {
            return BannerPro(
                projectRelease: ProjectRelease.values[index],
                height: isMobile ? 700 : (index % 2 + 4) * 130);
          });

      final Widget isolatedGrid = RepaintBoundary(child: grid);

      return PageTicker(
        child: Title(
          title:
              '${AppLocalizations.of(context)!.projects} | Alejandro Aguilar Alba',
          color: Colors.black,
          child: Scaffold(
              body: Stack(children: [
            Positioned.fill(
                child: isMobile || reduceMotion
                    ? isolatedGrid
                    : AnimatedBackground(
                        behaviour: RandomParticleBehaviour(
                            paint: Paint(),
                            options: ParticleOptions(
                                baseColor: Colors.green,
                                opacityChangeRate: 0.25,
                                minOpacity:
                                    state.appTheme.isDarkMode() ? 0.11 : 0.08,
                                maxOpacity:
                                    state.appTheme.isDarkMode() ? 0.45 : 0.13,
                                spawnMinSpeed: 20.0,
                                spawnMaxSpeed: 30.0,
                                spawnMinRadius: 7.0,
                                spawnMaxRadius: 30.0,
                                particleCount: 8)),
                        vsync: this,
                        child: isolatedGrid)),
            Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: CustomAppBar(
                    learning: Row(children: [
                      IconButton(
                          onPressed: () => context.canPop()
                              ? context.pop()
                              : context.go('/'),
                          icon: const Icon(Icons.arrow_back_ios_new_outlined))
                    ]),
                    changeScroll: null,
                    changeTop: true,
                    onDoubleTap: () {},
                    canNotTapButton: false))
          ])),
        ),
      );
    });
  }
}
