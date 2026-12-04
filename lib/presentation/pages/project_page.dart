import 'package:animated_background/animated_background.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:proyect_porfolio/data/dataSource/project_data.dart';
import 'package:proyect_porfolio/presentation/screens/project_screen.dart';
import 'package:proyect_porfolio/presentation/widgets/common/page_ticker.dart';

class ProjectPage extends StatefulWidget {
  final ProjectRelease project;

  const ProjectPage({
    super.key,
    required this.project,
  });

  @override
  State<ProjectPage> createState() => _ProjectPageState();
}

class _ProjectPageState extends State<ProjectPage>
    with TickerProviderStateMixin {
  final ValueNotifier<bool> _mouseOverImage = ValueNotifier(false);

  final ParticleOptions particleOptions = const ParticleOptions(
    baseColor: Colors.orange,
    opacityChangeRate: 0.30,
    minOpacity: 0.08,
    maxOpacity: 0.45,
    spawnMinSpeed: 20.0,
    spawnMaxSpeed: 30.0,
    spawnMinRadius: 7.0,
    spawnMaxRadius: 30.0,
    particleCount: 6,
  );

  void _setMouseOverImage(bool over) => _mouseOverImage.value = over;

  @override
  void dispose() {
    _mouseOverImage.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PageTicker(
      child: Title(
        title: '${widget.project.project.name} | Alejandro Aguilar Alba',
        color: Colors.black,
        child: ProjectScreen(
          project: widget.project,
          particleOptions: particleOptions,
          goBack: () => context.canPop() ? context.pop() : context.go('/'),
          vsync: this,
          mouseInImage: _mouseOverImage,
          mouseOverImage: _setMouseOverImage,
        ),
      ),
    );
  }
}
