import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_web_plugins/url_strategy.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'my_app.dart' deferred as my_app;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  usePathUrlStrategy();

  try {
    // Carga en paralelo la librería diferida, el entorno y las preferencias.
    // El splash HTML se mantiene visible hasta que Flutter pinta el primer frame.
    final prefsFuture = SharedPreferences.getInstance();
    final envFuture = dotenv.load(fileName: 'assets/.env');

    await my_app.loadLibrary();
    final prefs = await prefsFuture;
    await envFuture;

    runApp(my_app.MyApp(prefs: prefs));
  } catch (error, stackTrace) {
    debugPrint('Error inicializando la aplicación: $error\n$stackTrace');
    runApp(_BootstrapErrorApp(error: error));
  }
}

class _BootstrapErrorApp extends StatelessWidget {
  const _BootstrapErrorApp({required this.error});

  final Object error;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: Colors.black,
      ),
      home: Scaffold(
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Text(
              'No se pudo iniciar la aplicación.\n$error',
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ),
    );
  }
}
