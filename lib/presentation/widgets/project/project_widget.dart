import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:go_router/go_router.dart';
import 'package:proyect_porfolio/domain/cubits/appTheme/app_theme_cubit.dart';
import 'package:proyect_porfolio/presentation/utils/calculate_size.dart';
import 'package:proyect_porfolio/presentation/widgets/customWidget/title_custom.dart';
import '../../../data/dataSource/menu_items.dart';
import '../../../data/dataSource/project_data.dart';
import '../../../l10n/app_localizations.dart';
import '../customWidget/custom_button_widget.dart';

class TopBannerListProjectWidget extends StatelessWidget {
  const TopBannerListProjectWidget({super.key});
  @override
  Widget build(BuildContext context) {
    final AppLocalizations locale = AppLocalizations.of(context)!;
    final Size size = MediaQuery.sizeOf(context);
    return SliverToBoxAdapter(
        child: Container(
            padding: EdgeInsets.symmetric(horizontal: size.width * .15),
            child: Wrap(
                crossAxisAlignment: WrapCrossAlignment.start,
                alignment: WrapAlignment.spaceBetween,
                children: [
                  TitleHome(
                      title: MenuItems.PROJECT.getTitle(locale),
                      subIcon: MenuItems.PROJECT.getIcon(size: 40),
                      haveWidth: false),
                  Padding(
                      padding: EdgeInsets.only(bottom: size.height * 0.05),
                      child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                              foregroundColor: Colors.white,
                              backgroundColor: Colors.green,
                              shadowColor: Colors.greenAccent,
                              elevation: 5,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(20.0)),
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 15, vertical: 15)),
                          onPressed: () => context.go("/projects"),
                          child: AutoSizeText(locale.see_project,
                              style: Theme.of(context).textTheme.labelLarge,
                              maxLines: 1)))
                ])));
  }
}

class MasonrySliver extends StatelessWidget {
  const MasonrySliver({super.key});

  int countColumns({required Size size}) {
    if (size.width < 770) return 1;
    if (size.width < 1300) return 2;
    if (size.width < 2000) return 3;
    if (CalculateSize.isDesktop(size)) return 4;
    return 1;
  }

  double viewportFraction({required Size size}) => CalculateSize.isTablet(size)
      ? 0.55
      : CalculateSize.isMobile(size)
          ? 0.75
          : 0.32;

  double aspectRatio({required Size size}) => CalculateSize.isTablet(size)
      ? 1.6
      : CalculateSize.isMobile(size)
          ? 0.8
          : 2.2;
  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.sizeOf(context);
    final int countColumn = countColumns(size: size);
    return SliverToBoxAdapter(
      child: Container(
        constraints: BoxConstraints(minHeight: size.height),
        padding: EdgeInsets.symmetric(horizontal: size.width * .1),
        alignment: Alignment.center,
        child: MasonryGridView.count(
          crossAxisCount: countColumn,
          mainAxisSpacing: 20,
          crossAxisSpacing: 20,
          padding: EdgeInsets.zero,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: countColumn > 3 ? countColumn : 3,
          itemBuilder: (context, index) {
            return Padding(
              padding: index < countColumn
                  ? EdgeInsets.only(
                      top: index == 0 ? 0 : (index % 2 + 0.5) * 70)
                  : EdgeInsets.zero,
              child: BannerPro(projectRelease: ProjectRelease.values[index]),
            );
          },
        ),
      ),
    );
  }
}

class BannerPro extends StatefulWidget {
  final ProjectRelease projectRelease;
  final double height;

  const BannerPro({super.key, required this.projectRelease, this.height = 570});

  @override
  State<BannerPro> createState() => _BannerProState();
}

class _BannerProState extends State<BannerPro>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  final ValueNotifier<bool> _isHover = ValueNotifier<bool>(false);

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 300));
    _animation = Tween<double>(begin: 0.7, end: 0.0).animate(CurvedAnimation(
        reverseCurve: Curves.linear,
        parent: _controller,
        curve: Curves.linear));
  }

  Widget bannerTitle() {
    return Padding(
      padding: const EdgeInsets.only(right: 10, left: 10, top: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AutoSizeText(
            maxLines: 1,
            widget.projectRelease.project.name,
            style: const TextStyle(
                fontSize: 25,
                color: Colors.blueAccent,
                fontWeight: FontWeight.bold),
          ),
          Row(
            children: [
              ButtonNavigationAction(
                callbackAction: () =>
                    _navigateToProjectPage(context, widget.projectRelease),
                urlSvg: "assets/svg/arrow_forward.svg",
              ),
              const SizedBox(width: 5),
              if (widget.projectRelease.project.urlPage != null)
                ButtonNavigation(
                    uri: Uri.parse(widget.projectRelease.project.urlPage!),
                    urlSvg: "assets/svg/web.svg"),
              if (widget.projectRelease.project.urlPage != null)
                const SizedBox(width: 5),
              ButtonNavigation(
                  uri: Uri.parse(widget.projectRelease.project.repositoryUrl),
                  urlSvg: "assets/svg/github.svg"),
            ],
          )
        ],
      ),
    );
  }

  Widget contentTitle() {
    final AppLocalizations locale = AppLocalizations.of(context)!;
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: AutoSizeText(
          widget.projectRelease.getDescription(locale),
          style: Theme.of(context)
              .textTheme
              .bodyLarge
              ?.copyWith(color: Colors.white),
        ),
      ),
    );
  }

  Widget animatedTop() {
    return ValueListenableBuilder<bool>(
      valueListenable: _isHover,
      builder: (context, value, child) {
        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          decoration: BoxDecoration(
              borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(20), topRight: Radius.circular(20)),
              gradient: LinearGradient(
                  begin: value ? Alignment.topRight : Alignment.topLeft,
                  end: value ? Alignment.centerLeft : Alignment.centerRight,
                  colors: widget.projectRelease.listBackgroundNoActive())),
          alignment: Alignment.bottomRight,
          height: 250,
          child: ClipRRect(
            borderRadius: const BorderRadius.only(topLeft: Radius.circular(40)),
            child: AnimatedBuilder(
              animation: _animation,
              builder: (context, child) {
                return Image(
                  image: ResizeImage(
                      AssetImage(widget.projectRelease.project.imgUrl),
                      width: 400),
                  colorBlendMode: BlendMode.darken,
                  color: Colors.black.withValues(alpha: _animation.value),
                  frameBuilder:
                      (context, child, frame, wasSynchronouslyLoaded) {
                    if (frame == null) {
                      return const CircularProgressIndicator();
                    }
                    return child;
                  },
                  filterQuality: FilterQuality.medium,
                  height: 200,
                  fit: BoxFit.cover,
                  alignment: Alignment.topLeft,
                  width: 250,
                );
              },
            ),
          ),
        );
      },
    );
  }

  void _navigateToProjectPage(BuildContext context, ProjectRelease project) =>
      context.push('/project/${project.name}');

  @override
  void dispose() {
    _controller.dispose();
    _isHover.dispose(); // Liberar ValueNotifier
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AppThemeCubit, AppThemeState>(
      builder: (context, state) {
        return Hero(
          tag: widget.projectRelease.project.name,
          child: Material(
            color: Colors.transparent,
            child: RepaintBoundary(
              child: MouseRegion(
                onHover: (event) {
                  if (_isHover.value) return;
                  _controller.forward();
                  _isHover.value = true;
                },
                onExit: (event) {
                  if (!_isHover.value) return;
                  _controller.reverse();
                  _isHover.value = false;
                },
                child: ValueListenableBuilder<bool>(
                  valueListenable: _isHover,
                  builder: (context, hoverValue, child) {
                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        color: state.appTheme.isDarkMode()
                            ? Colors.black
                            : Colors.grey.shade900,
                        boxShadow: [
                          state.appTheme.isDarkMode()
                              ? BoxShadow(
                                  color: Colors.white.withValues(alpha: 0.5),
                                  blurRadius: 15)
                              : BoxShadow(
                                  color:
                                      Colors.blueAccent.withValues(alpha: 0.7),
                                  blurRadius: 15)
                        ],
                      ),
                      height: widget.height,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          animatedTop(),
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.all(10),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  bannerTitle(),
                                  contentTitle(),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
