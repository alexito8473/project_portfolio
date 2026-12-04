import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:proyect_porfolio/data/dataSource/project_data.dart';
import 'package:proyect_porfolio/presentation/pages/certificate_page.dart';
import 'package:proyect_porfolio/presentation/pages/home_page.dart';
import 'package:proyect_porfolio/presentation/pages/list_project_page.dart';
import 'package:proyect_porfolio/presentation/pages/project_page.dart';

import '../../data/dataSource/certificate_data.dart';

final GoRouter router = GoRouter(routes: <RouteBase>[
  GoRoute(
      path: '/',
      builder: (BuildContext context, GoRouterState state) => const HomePage(),
      routes: <RouteBase>[
        GoRoute(
            path: 'projects',
            pageBuilder: (context, state) => CustomTransitionPage(
                key: state.pageKey,
                reverseTransitionDuration: const Duration(milliseconds: 400),
                maintainState: true,
                transitionDuration: const Duration(milliseconds: 400),
                child: const ListProjectPage(),
                transitionsBuilder: (context, animation, _, child) =>
                    FadeTransition(opacity: animation, child: child))),
        GoRoute(
            path: 'certificate/:cert',
            pageBuilder: (context, state) {
              final certName = state.pathParameters['cert']!;
              final cert = Certificate.values.firstWhere(
                (e) => e.name == certName,
                orElse: () => Certificate.AWARD_ALGECIRAS, // valor por defecto
              );
              return CustomTransitionPage(
                  key: state.pageKey,
                  reverseTransitionDuration: const Duration(milliseconds: 400),
                  maintainState: true,
                  transitionDuration: const Duration(milliseconds: 400),
                  child: CertificatePage(certificate: cert),
                  transitionsBuilder: (context, animation, _, child) =>
                      FadeTransition(opacity: animation, child: child));
            }),
        GoRoute(
            path: 'project/:project',
            pageBuilder: (context, state) {
              final projectName = state.pathParameters['project']!;
              final project = ProjectRelease.values.firstWhere(
                  (e) => e.name == projectName,
                  orElse: () => ProjectRelease.ANIME);
              return CustomTransitionPage(
                  key: state.pageKey,
                  reverseTransitionDuration: const Duration(milliseconds: 400),
                  maintainState: true,
                  transitionDuration: const Duration(milliseconds: 400),
                  child: ProjectPage(project: project),
                  transitionsBuilder: (context, animation, _, child) =>
                      FadeTransition(opacity: animation, child: child));
            })
      ])
]);
