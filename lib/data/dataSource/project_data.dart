import 'package:flutter/material.dart';
import '../../l10n/app_localizations.dart';
import '../models/project.dart';

enum ProjectRelease {
  J_FORGE(
      project: Project(
          name: "JForge",
          imgUrl: "assets/images/projects/jForge/1.webp",
          imgUrlComplete: "assets/images/projects/jForge/1_full.webp",
          imgCompleteIsVertical: false,
          imgIconLanguage: ["assets/svg/programLanguage/java.svg", "assets/svg/intellij.svg"],
          repositoryUrl: 'https://github.com/alexito8473/JForge')),
  ANIMATED_TEXT_EFFECTS(
      project: Project(
          name: "animated_text_effects",
          imgUrl: "assets/images/projects/animatedTextEffects/1.webp",
          imgUrlComplete: "assets/images/projects/animatedTextEffects/1_full.webp",
          imgCompleteIsVertical: false,
          imgIconLanguage: ["assets/svg/programLanguage/flutter.svg", "assets/svg/intellij.svg"],
          urlPage: 'https://pub.dev/packages/animated_text_effects',
          repositoryUrl: 'https://github.com/alexito8473/animated_text_effects')),
  PROCESS_OPTIMIZER(
      project: Project(
          name: "ProcessOptimizer",
          imgUrl: "assets/images/projects/processOptimizer/1.webp",
          imgUrlComplete: "assets/images/projects/processOptimizer/1_full.webp",
          imgCompleteIsVertical: false,
          imgIconLanguage: ["assets/svg/programLanguage/c++.svg", "assets/svg/visual_studio.svg"],
          repositoryUrl: 'https://github.com/alexito8473/project_portfolio')),
  TV_REMOTE(
      project: Project(
          name: "Android TV remote",
          imgUrl: "assets/images/projects/remoteTV/1.webp",
          imgUrlComplete: "assets/images/projects/remoteTV/1_full.webp",
          imgCompleteIsVertical: true,
          imgIconLanguage: ["assets/svg/programLanguage/flutter.svg", "assets/svg/intellij.svg"],
          repositoryUrl: 'https://github.com/alexito8473/android_tv_remote')),
  ANIME(
      project: Project(
          name: "Anime",
          imgUrl: "assets/images/projects/anime/1.webp",
          imgUrlComplete: "assets/images/projects/anime/1_full.webp",
          imgCompleteIsVertical: true,
          imgIconLanguage: ["assets/svg/programLanguage/flutter.svg", "assets/svg/intellij.svg"],
          repositoryUrl: 'https://github.com/alexito8473/anime')),
  BEAUTIFUL_TIMELINE(
      project: Project(
          name: "beautiful_timeline",
          imgUrl: "assets/images/projects/beautifulTimeline/1.webp",
          imgUrlComplete: "assets/images/projects/beautifulTimeline/1_full.webp",
          imgIconLanguage: ["assets/svg/programLanguage/flutter.svg", "assets/svg/intellij.svg"],
          urlPage: 'https://pub.dev/packages/beautiful_timeline',
          imgCompleteIsVertical: false,
          repositoryUrl: 'https://github.com/alexito8473/beautiful_timeline')),
  AC_LOGISTICSS(
      project: Project(
          name: "AcLogistics",
          imgUrl: "assets/images/projects/acLogistics/1.webp",
          imgUrlComplete: "assets/images/projects/acLogistics/1_full.webp",
          imgCompleteIsVertical: false,
          urlPage: "https://aclogisticss.web.app/",
          imgIconLanguage: ["assets/svg/programLanguage/angular.svg",
            "assets/svg/programLanguage/firebase.svg",
            "assets/svg/intellij.svg"],
          repositoryUrl: 'https://github.com/alexito8473/acLogistics')),
  TASTYDASH(
      project: Project(
          name: "TastyDash",
          imgUrl: "assets/images/projects/tasty/1.webp",
          imgUrlComplete: "assets/images/projects/tasty/1_full.webp",
          imgCompleteIsVertical: true,
          imgIconLanguage: ["assets/svg/programLanguage/flutter.svg", "assets/svg/programLanguage/firebase.svg", "assets/svg/intellij.svg"],
          repositoryUrl: 'https://github.com/alexito8473/TastyDashProject')),
  TIC_TAC_TOE(
      project: Project(
          name: "Tic tac toe",
          imgUrl: "assets/images/projects/ticTacToe/1.webp",
          imgUrlComplete: "assets/images/projects/ticTacToe/1_full.webp",
          imgCompleteIsVertical: false,
          imgIconLanguage: ["assets/svg/programLanguage/react.svg", "assets/svg/programLanguage/javascript.svg", "assets/svg/visualStudioCode.svg"],
          urlPage: "https://project-tic-tac-toe-seven.vercel.app/",
          repositoryUrl: 'https://github.com/alexito8473/project-tic-tac-toe')),
  ULTRA_RESTAURANT(
      project: Project(
          name: "Ultra Restaurant",
          imgUrl: "assets/images/projects/ultraRestaurant/1.webp",
          imgUrlComplete: "assets/images/projects/ultraRestaurant/1_Full.webp",
          imgCompleteIsVertical: true,
          imgIconLanguage: ["assets/svg/programLanguage/kotlin.svg", "assets/svg/intellij.svg"],
          repositoryUrl: 'https://github.com/alexito8473/TrabajoAndroid')),
  POKE_API(
      project: Project(
          name: "Poke api",
          imgUrl: "assets/images/projects/pokeApi/1.webp",
          imgUrlComplete: "assets/images/projects/pokeApi/1_full.webp",
          imgCompleteIsVertical: true,
          imgIconLanguage: ["assets/svg/programLanguage/flutter.svg", "assets/svg/intellij.svg"],
          repositoryUrl: 'https://github.com/alexito8473/pokeapi')),
  GAMING_IA(
      project: Project(
          name: "Gaming ia",
          imgUrl: "assets/images/projects/gamingIa/1.webp",
          imgUrlComplete: "assets/images/projects/gamingIa/1_full.webp",
          imgCompleteIsVertical: true,
          imgIconLanguage: ["assets/svg/programLanguage/flutter.svg", "assets/svg/intellij.svg"],
          repositoryUrl: 'https://github.com/alexito8473/gaming_ia')),
  GOMOKU(
      project: Project(
          name: "Gomoku",
          imgUrl: "assets/images/projects/gomoku/1.webp",
          imgUrlComplete:  "assets/images/projects/gomoku/1_full.webp",
          imgCompleteIsVertical: false,
          imgIconLanguage: ["assets/svg/programLanguage/java.svg", "assets/svg/eclipse.svg"],
          repositoryUrl: 'https://github.com/alexito8473/gomoku-Alejandro-Aguilar')),
  OTELO(
      project: Project(
          name: "Otelo",
          imgUrl: "assets/images/projects/goReversi/1.webp",
          imgUrlComplete: "assets/images/projects/goReversi/1_full.webp",
          imgCompleteIsVertical: false,
          imgIconLanguage: ["assets/svg/programLanguage/java.svg", "assets/svg/eclipse.svg"],
          repositoryUrl: 'https://github.com/alexito8473/Go')),
  APP_TEACHER(
      project: Project(
          name: "App Teacher",
          imgUrl: "assets/images/projects/appTeacher/1.webp",
          imgUrlComplete: "assets/images/projects/appTeacher/1_full.webp",
          imgCompleteIsVertical: true,
          imgIconLanguage: ["assets/svg/programLanguage/maui.svg", "assets/svg/visualStudio.svg", "assets/svg/programLanguage/firebase.svg"],
          repositoryUrl: 'https://github.com/alexito8473/TastyDashProject')),
  APP_STUDENT(
      project: Project(
          name: "App Student",
          imgUrl: "assets/images/projects/appStudent/1.webp",
          imgUrlComplete:  "assets/images/projects/appStudent/1_full.webp",
          imgCompleteIsVertical: true,
          imgIconLanguage: ["assets/svg/programLanguage/maui.svg", "assets/svg/visualStudio.svg", "assets/svg/programLanguage/firebase.svg"],
          repositoryUrl: 'https://github.com/alexito8473/TastyDashProject')),

  IMC_CALCULATOR(
      project: Project(
          name: "Imc Calculator",
          imgUrl: "assets/images/projects/imcCalculator/1.webp",
          imgUrlComplete: "assets/images/projects/imcCalculator/1_full.webp",
          imgCompleteIsVertical: true,
          imgIconLanguage: ["assets/svg/programLanguage/maui.svg", "assets/svg/visualStudio.svg"],
          repositoryUrl: 'https://github.com/alexito8473/TrabajoAndroid')),
  PAINT_VANILLA(
      project: Project(
          name: "Paint vanilla",
          imgCompleteIsVertical: false,
          imgUrlComplete: "assets/images/projects/paintVanilla/1_full.webp",
          imgUrl: "assets/images/projects/paintVanilla/1.webp",
          imgIconLanguage: [
            "assets/svg/programLanguage/html.svg",
            "assets/svg/programLanguage/css.svg",
            "assets/svg/programLanguage/javascript.svg",
            "assets/svg/visualStudioCode.svg"
          ],
          urlPage: "https://paintprojectalejandroaguilaralba.vercel.app/",
          repositoryUrl: 'https://github.com/alexito8473/paintProject')),
  ;

  const ProjectRelease({required this.project});

  final Project project;

  List<Color> listBackgroundNoActive() {
    switch (this) {
      case ProjectRelease.TASTYDASH:
        return [Colors.teal, Colors.amber];

      case ProjectRelease.GOMOKU:
        return [Colors.red, Colors.indigo];

      case ProjectRelease.OTELO:
        return [Colors.deepPurple, Colors.lime];

      case ProjectRelease.APP_TEACHER:
        return [Colors.cyan, Colors.deepOrange];

      case ProjectRelease.APP_STUDENT:
        return [Colors.pink, Colors.green];

      case ProjectRelease.ULTRA_RESTAURANT:
        return [Colors.brown, Colors.yellow];

      case ProjectRelease.IMC_CALCULATOR:
        return [Colors.blueGrey, Colors.orange];

      case ProjectRelease.PAINT_VANILLA:
        return [Colors.purple, Colors.lightBlue];

      case ProjectRelease.TIC_TAC_TOE:
        return [Colors.greenAccent, Colors.redAccent];

      case ProjectRelease.POKE_API:
        return [Colors.indigoAccent, Colors.orangeAccent];

      case ProjectRelease.ANIME:
        return [Colors.pinkAccent, Colors.tealAccent];

      case ProjectRelease.TV_REMOTE:
        return [Colors.red, Colors.yellow];
      case ProjectRelease.BEAUTIFUL_TIMELINE:
        return [Colors.deepPurpleAccent, Colors.orangeAccent];
      case ProjectRelease.ANIMATED_TEXT_EFFECTS:
        return [Colors.blueGrey, Colors.limeAccent];
      case ProjectRelease.AC_LOGISTICSS:
        return [Colors.yellow, Colors.deepPurpleAccent];
      case ProjectRelease.J_FORGE:
        return [Colors.red, Colors.yellowAccent];
      case ProjectRelease.PROCESS_OPTIMIZER:
        return [Colors.green, Colors.lightBlue];
      case ProjectRelease.GAMING_IA:
        return [Colors.indigo, Colors.black];
    }
  }

  String getDescription(AppLocalizations locale) {
    switch (this) {
      case ProjectRelease.TASTYDASH:
        return locale.descriptionTasty;
      case ProjectRelease.GOMOKU:
        return locale.descriptionGomoku;
      case ProjectRelease.OTELO:
        return locale.descriptionOtelo;
      case ProjectRelease.APP_TEACHER:
        return locale.descriptionAppTeacher;
      case ProjectRelease.APP_STUDENT:
        return locale.descriptionAppStudent;
      case ProjectRelease.ULTRA_RESTAURANT:
        return locale.descriptionUltraRestaurant;
      case ProjectRelease.IMC_CALCULATOR:
        return locale.descriptionImcCalculator;
      case ProjectRelease.PAINT_VANILLA:
        return locale.descriptionProjectPaint;
      case ProjectRelease.TIC_TAC_TOE:
        return locale.descriptionTicTacToe;
      case ProjectRelease.POKE_API:
        return locale.descriptionPokeApi;
      case ProjectRelease.ANIME:
        return locale.descriptionAnime;
      case ProjectRelease.TV_REMOTE:
        return locale.descriptionAndroidTVRemote;
      case ProjectRelease.BEAUTIFUL_TIMELINE:
        return locale.descriptionBeautifulTimeline;
      case ProjectRelease.ANIMATED_TEXT_EFFECTS:
        return locale.descriptionAnimatedTextEffect;
      case ProjectRelease.AC_LOGISTICSS:
        return locale.descriptionAcLogistic;
      case ProjectRelease.J_FORGE:
        return locale.descriptionJForge;
      case ProjectRelease.PROCESS_OPTIMIZER:
        return locale.descriptionProcessOptimizer;
      case ProjectRelease.GAMING_IA:
        return locale.descriptionGamingIa;
    }
  }
}
