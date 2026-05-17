import 'package:flutter/material.dart';
import 'routes/routes.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Poppins',
        pageTransitionsTheme: PageTransitionsTheme(
          builders: {
            // Menggunakan animasi kustom untuk semua platform
            TargetPlatform.android: const CustomPageTransitionBuilder(),
            TargetPlatform.iOS: const CustomPageTransitionBuilder(),
            TargetPlatform.windows: const CustomPageTransitionBuilder(),
          },
        ),
      ),
      initialRoute: AppRoutes.home,
      routes: AppRoutes.routes,
    );
  }
}

// Membuat custom transisi animasi yang premium (Fade + Slide)
class CustomPageTransitionBuilder extends PageTransitionsBuilder {
  const CustomPageTransitionBuilder();

  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    return FadeTransition(
      opacity: animation,
      child: SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0.05, 0), // Slide sedikit dari kanan
          end: Offset.zero,
        ).animate(CurvedAnimation(
          parent: animation,
          curve: Curves.easeOutCubic, // Animasi smooth
        )),
        child: child,
      ),
    );
  }
}
