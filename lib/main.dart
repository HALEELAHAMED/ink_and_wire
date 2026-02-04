import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ink_and_wire/core/theme/app_colors.dart';
import 'package:ink_and_wire/features/splash/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const ProviderScope(child: InkAndWireApp()));
}

class InkAndWireApp extends ConsumerWidget {
  const InkAndWireApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp(
      title: 'Ink & Wire',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.black,
        pageTransitionsTheme: const PageTransitionsTheme(
          builders: {
            TargetPlatform.android: FadeUpwardsPageTransitionsBuilder(),
            TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
          },
        ),
        textSelectionTheme: TextSelectionThemeData(
          cursorColor: AppColors.neonGreen,
          selectionHandleColor: AppColors.neonGreen,
          selectionColor: AppColors.neonGreen.withOpacity(0.3),
        ),
      ),
      home: const SplashScreen(),
    );
  }
}
