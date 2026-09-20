import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:proyect_porfolio/data/dataSource/project_data.dart';
import 'package:proyect_porfolio/domain/cubits/appLocale/app_locale_cubit.dart';
import 'package:proyect_porfolio/domain/cubits/appTheme/app_theme_cubit.dart';
import 'package:proyect_porfolio/l10n/app_localizations.dart';
import 'package:proyect_porfolio/presentation/widgets/customWidget/custom_button_widget.dart';

class ProjectPage extends StatefulWidget {
  final ProjectRelease project;

  const ProjectPage({
    super.key,
    required this.project,
  });

  @override
  State<ProjectPage> createState() => _ProjectPageState();
}

class _ProjectPageState extends State<ProjectPage> {
  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.sizeOf(context);
    final AppLocalizations locale = AppLocalizations.of(context)!;
    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            BlocSelector<AppThemeCubit, AppThemeState, bool>(
                selector: (state) => state.appTheme.isDarkMode(), builder: (context, state) => _buildAppBar(size, state)),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                  24,
                  20,
                  24,
                  60,
                ),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    if (widget.project.project.imgCompleteIsVertical) {
                      return _buildVerticalLayout(constraints,locale);
                    }

                    return _buildHorizontalLayout(locale,size);
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAppBar(Size size, bool isDarkMode) {
      return SliverAppBar(
        surfaceTintColor: Colors.transparent,
        elevation: 2,
        leading: Padding(
          padding: const EdgeInsets.only(left: 16),
          child: _buildBackButton(),
        ),
        title: Text(
          widget.project.name,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      );

  }

  Widget _buildBackButton() {
    return IconButton(
        onPressed: () => context.pop(),
        icon: Icon(
          Icons.arrow_back_rounded
        ));
  }

  // ===========================================================================
  // HORIZONTAL
  // ===========================================================================

  Widget _buildHorizontalLayout(AppLocalizations locale,Size size) {
    return Center(
      child: Column(
        children: [
          _buildImageCard(height:size.height*0.5),
          _buildInfoCard(locale)
        ],
      ) ,
    );
  }

  Widget _buildVerticalLayout(BoxConstraints constraints, AppLocalizations locale) {
    // Móvil / tablet pequeño
    if (constraints.maxWidth < 800) {
      return Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: 850,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildImageCard(
                height: 650,
              ),
              const SizedBox(height: 28),
              _buildInfoCard(locale),
            ],
          ),
        ),
      );
    }

    // Desktop
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          maxWidth: 1150,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 6,
                  child: _buildImageCard(
                    height: 680,
                  ),
                ),
                const SizedBox(width: 36),
                Expanded(
                  flex: 4,
                  child: _buildInfoCard(locale),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // ===========================================================================
  // IMAGE
  // ===========================================================================

  Widget _buildImageCard({
    required double height,
  }) {
    return Container(
      width: double.infinity,
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.25),
            blurRadius: 30,
            offset: const Offset(0, 15),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Image.asset(
        widget.project.project.imgUrlComplete,
        fit: BoxFit.contain,
      ),
    );
  }

  // ===========================================================================
  // INFORMATION
  // ===========================================================================

  Widget _buildInfoCard(AppLocalizations locale) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSectionTitle(
            icon: Icons.info_outline_rounded,
            title: 'About this project',
          ),
          const SizedBox(height: 18),
          Text(
            widget.project.getDescription(locale),
            style: TextStyle(
              fontSize: 16,
              height: 1.7,
            ),
          ),
          const SizedBox(height: 30),
          _buildDivider(),
          const SizedBox(height: 26),
          _buildSectionTitle(
            icon: Icons.code_rounded,
            title: 'Technologies',
          ),
          const SizedBox(height: 18),
          _buildTechnologies(),
          const SizedBox(height: 30),
          _buildDivider(),
          const SizedBox(height: 26),
          _buildSectionTitle(
            icon: Icons.link_rounded,
            title: 'Links',
          ),
          const SizedBox(height: 18),
          _buildActions(),
        ],
      ),
    );
  }

  // ===========================================================================
  // SECTION TITLE
  // ===========================================================================

  Widget _buildSectionTitle({
    required IconData icon,
    required String title,
  }) {
    return Row(
      children: [
        Container(
          width: 34,
          height: 34,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(
            icon,
            size: 18,
          ),
        ),
        const SizedBox(width: 12),
        Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 17,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }

  Widget _buildDivider() {
    return Container(
      height: 1,
    );
  }

  Widget _buildTechnologies() {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: widget.project.project.imgIconLanguage.map(
        (icon) {
          return Container(
            width: 52,
            height: 52,
            padding: const EdgeInsets.all(11),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
            ),
            child: SvgPicture.asset(
              icon,
            ),
          );
        },
      ).toList(),
    );
  }

  Widget _buildActions() {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: [
        if (widget.project.project.urlPage != null)
          ButtonNavigation(
            uri: Uri.parse(
              widget.project.project.urlPage!,
            ),
            urlSvg: "assets/svg/web.svg",
          ),
        ButtonNavigation(
          uri: Uri.parse(
            widget.project.project.repositoryUrl,
          ),
          urlSvg: "assets/svg/github.svg",
        ),
      ],
    );
  }
}
