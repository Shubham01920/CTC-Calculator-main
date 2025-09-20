import 'package:ctc_calc/pages/splash_screen_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:dynamic_color/dynamic_color.dart'; // ← Add this

import 'provider/navigation_provider.dart';

void main() async {
  // Your existing initializations are preserved
  WidgetsFlutterBinding.ensureInitialized();
  await MobileAds.instance.initialize();

  // Set up the immersive, edge-to-edge UI
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    systemNavigationBarColor: Colors.transparent,
    statusBarColor: Colors.transparent,
  ));

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // The MultiProvider setup is preserved
    return MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => NavigationProvider())],
      // DynamicColorBuilder provides wallpaper-based colors
      child: DynamicColorBuilder(
        builder: (ColorScheme? lightDynamic, ColorScheme? darkDynamic) {
          // Define the color schemes, falling back to Indigo if dynamic color is unavailable
          final lightColorScheme = lightDynamic ?? ColorScheme.fromSeed(seedColor: Colors.indigo);
          final darkColorScheme = darkDynamic ?? ColorScheme.fromSeed(seedColor: Colors.indigo, brightness: Brightness.dark);

          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'CTC Calculator',
            // Set the light theme with Material 3 enabled
            theme: ThemeData(
              useMaterial3: true,
              colorScheme: lightColorScheme,
            ),
            // Set the dark theme
            darkTheme: ThemeData(
              useMaterial3: true,
              colorScheme: darkColorScheme,
            ),
            // Your existing home widget is preserved
            home: SplashScreenPage()
          );
        },
      ),
    );
  }
}