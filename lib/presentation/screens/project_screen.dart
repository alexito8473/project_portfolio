import 'package:animated_background/animated_background.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:proyect_porfolio/data/dataSource/project_data.dart';
import 'package:proyect_porfolio/domain/cubits/appTheme/app_theme_cubit.dart';
import 'package:proyect_porfolio/l10n/app_localizations.dart';
import 'package:proyect_porfolio/presentation/utils/calculate_size.dart';
import 'package:proyect_porfolio/presentation/widgets/customWidget/custom_button_widget.dart';

class ProjectScreen extends StatelessWidget {
  final ProjectRelease project;
  final ParticleOptions particleOptions;
  final VoidCallback goBack;
  final TickerProvider vsync;
  final ValueNotifier<bool> mouseInImage;
  final void Function(bool action) mouseOverImage;

  const ProjectScreen(
      {super.key,
      required this.project,
      required this.goBack,
      required this.particleOptions,
      required this.vsync,
      required this.mouseInImage,
      required this.mouseOverImage});

  void _showConfirm(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: true,
      fullscreenDialog: true,
      anchorPoint: Offset.zero,
      builder: (context) => Dialog(
          child: ZoomableImage(
              imageUrl: project.project.imgUrlComplete,
              onHoverChanged: mouseOverImage)),
    );
  }

  Widget _buildImageCard({required Size size}) {
    return BlocSelector<AppThemeCubit, AppThemeState, bool>(
      selector: (state) => state.appTheme.isDarkMode(),
      builder: (context, isDarkMode) {
        return Container(
          width: double.infinity,
          margin: EdgeInsets.symmetric(
            horizontal: size.width * 0.1,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: isDarkMode
                    ? Colors.white.withValues(alpha: .25)
                    : Colors.black.withValues(alpha: .8),
                blurRadius: 30,
              ),
            ],
          ),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            autofocus: false,
            overlayColor: WidgetStatePropertyAll(Colors.transparent),
            onTap: () {
              _showConfirm(context);
            },
            child: Image.asset(
              project.project.imgUrlComplete,
              fit: BoxFit.contain,
              cacheWidth: (size.width * 0.8).round().clamp(400, 1800),
              filterQuality: FilterQuality.medium,
            ),
          ),
        );
      },
    );
  }

  Widget _buildSectionTitle({required IconData icon, required String title}) =>
      Row(
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(10)),
            child: Icon(icon, size: 18),
          ),
          const SizedBox(width: 8),
          Text(title, style: const TextStyle(fontSize: 17)),
        ],
      );
  Widget _card({required Size size, required Widget child}) {
    return BlocSelector<AppThemeCubit, AppThemeState, bool>(
      selector: (state) => state.appTheme.isDarkMode(),
      builder: (context, isDarkMode) {
        return Container(
            padding: EdgeInsets.symmetric(
                horizontal: size.width * 0.02, vertical: size.height * 0.01),
            decoration: BoxDecoration(
              color: isDarkMode
                  ? Colors.orange.withAlpha(50)
                  : Colors.orange.withAlpha(80),
              borderRadius: BorderRadius.all(Radius.circular(20)),
              border: Border.all(
                  color: isDarkMode
                      ? Colors.orange.withAlpha(30)
                      : Colors.orange.withAlpha(140),
                  width: 2),
            ),
            child: child);
      },
    );
  }

  Widget _buildInfoCard(
          {required AppLocalizations locale, required Size size}) =>
      Container(
        width: double.infinity,
        padding: const EdgeInsets.all(28),
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(24)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 20,
          children: [
            _card(
                size: size,
                child: Column(
                  spacing: 10,
                  children: [
                    _buildSectionTitle(
                        icon: Icons.info_outline_rounded,
                        title: locale.aboutProject.toUpperCase()),
                    Text(project.getDescription(locale),
                        style: TextStyle(fontSize: 16, height: 1.7)),
                  ],
                )),
            _card(
                size: size,
                child: Column(
                  spacing: 10,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildSectionTitle(
                        icon: Icons.code_rounded,
                        title: locale.technology.toUpperCase()),
                    Wrap(
                        spacing: 10,
                        runSpacing: 10,
                        crossAxisAlignment: WrapCrossAlignment.start,
                        alignment: WrapAlignment.start,
                        children: project.project.imgIconLanguage
                            .map((icon) => Container(
                                width: 52,
                                height: 52,
                                padding: const EdgeInsets.all(11),
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(14)),
                                child: SvgPicture.asset(icon)))
                            .toList())
                  ],
                )),
            _card(
                size: size,
                child: Column(
                  spacing: 10,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildSectionTitle(
                        icon: Icons.link_rounded,
                        title: locale.links.toUpperCase()),
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: [
                        if (project.project.urlPage != null)
                          ButtonNavigation(
                              uri: Uri.parse(project.project.urlPage!),
                              urlSvg: "assets/svg/web.svg"),
                        ButtonNavigation(
                            uri: Uri.parse(project.project.repositoryUrl),
                            urlSvg: "assets/svg/github.svg"),
                      ],
                    ),
                    SizedBox(height: 1)
                  ],
                ))
          ],
        ),
      );

  Widget _contentImageLong(
      {required bool isMobile,
      required Size size,
      required AppLocalizations locale}) {
    if (isMobile) {
      return Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1150),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildImageCard(size: size),
              _buildInfoCard(locale: locale, size: size)
            ],
          ),
        ),
      );
    }
    return Container(
      alignment: Alignment.center,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: size.width * 0.01,
            children: [
              Expanded(flex: 3, child: _buildImageCard(size: size)),
              Expanded(
                  flex: 4, child: _buildInfoCard(locale: locale, size: size)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _appBar() {
    return SliverAppBar(
      surfaceTintColor: Colors.transparent,
      elevation: 2,
      leading: Padding(
        padding: const EdgeInsets.only(left: 16),
        child:
            IconButton(onPressed: goBack, icon: Icon(Icons.arrow_back_rounded)),
      ),
      title: Text(project.project.name,
          maxLines: 1, overflow: TextOverflow.ellipsis),
    );
  }

  Widget _content(
      {required bool isMobile,
      required Size size,
      required AppLocalizations locale}) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: EdgeInsets.symmetric(
            horizontal: size.width * 0.005, vertical: size.height * 0.05),
        child: project.project.imgCompleteIsVertical
            ? _contentImageLong(size: size, locale: locale, isMobile: isMobile)
            : Center(
                child: Column(children: [
                _buildImageCard(size: size),
                _buildInfoCard(locale: locale, size: size)
              ])),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.sizeOf(context);
    final AppLocalizations locale = AppLocalizations.of(context)!;
    final bool isMobile = CalculateSize.isMobile(size);
    final bool reduceMotion =
        MediaQuery.maybeOf(context)?.disableAnimations ?? false;
    final content = SafeArea(
        child: ValueListenableBuilder<bool>(
      valueListenable: mouseInImage,
      builder: (context, isZoomed, child) {
        return CustomScrollView(
          physics: isZoomed ? const NeverScrollableScrollPhysics() : null,
          slivers: [
            _appBar(),
            _content(locale: locale, size: size, isMobile: isMobile),
          ],
        );
      },
    ));

    return Material(
      child: isMobile || reduceMotion
          ? content
          : AnimatedBackground(
              behaviour: RandomParticleBehaviour(
                  paint: Paint(), options: particleOptions),
              vsync: vsync,
              child: RepaintBoundary(child: content),
            ),
    );
  }
}

class ZoomableImage extends StatefulWidget {
  final String imageUrl;
  final ValueChanged<bool> onHoverChanged;

  const ZoomableImage({
    super.key,
    required this.imageUrl,
    required this.onHoverChanged,
  });

  @override
  State<ZoomableImage> createState() => _ZoomableImageState();
}

class _ZoomableImageState extends State<ZoomableImage> {
  final TransformationController _transformationController =
      TransformationController();

  static const double _minScale = 1.0;
  static const double _maxScale = 10;

  @override
  void dispose() {
    _transformationController.dispose();
    super.dispose();
  }

  void _zoomWithMouseWheel(PointerScrollEvent event) {
    final double currentScale =
        _transformationController.value.getMaxScaleOnAxis();

    final double zoomFactor = event.scrollDelta.dy < 0 ? 1.15 : 1 / 1.15;

    final double newScale = (currentScale * zoomFactor).clamp(
      _minScale,
      _maxScale,
    );

    if ((newScale - currentScale).abs() < 0.0001) {
      return;
    }

    final double realFactor = newScale / currentScale;

    final Offset focalPoint = event.localPosition;

    final Matrix4 matrix = Matrix4.copy(_transformationController.value);

    matrix
      ..translateByDouble(focalPoint.dx, focalPoint.dy, 0, 1)
      ..scaleByDouble(realFactor, realFactor, realFactor, 1)
      ..translateByDouble(-focalPoint.dx, -focalPoint.dy, 0, 1);

    _transformationController.value = matrix;
    widget.onHoverChanged(newScale > 1.001);
  }

  void _notifyZoomState() {
    final double scale = _transformationController.value.getMaxScaleOnAxis();
    widget.onHoverChanged(scale > 1.001);
  }

  @override
  Widget build(BuildContext context) {
    return Listener(
      onPointerSignal: (event) {
        if (event is PointerScrollEvent) {
          _zoomWithMouseWheel(event);
        }
      },
      child: InteractiveViewer(
        transformationController: _transformationController,
        panEnabled: true,
        minScale: _minScale,
        maxScale: _maxScale,
        onInteractionEnd: (_) => _notifyZoomState(),
        child: Image.asset(
          widget.imageUrl,
          fit: BoxFit.cover,
          filterQuality: FilterQuality.medium,
        ),
      ),
    );
  }
}
