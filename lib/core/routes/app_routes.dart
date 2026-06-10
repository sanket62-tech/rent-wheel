import 'package:flutter/material.dart';
import '../../features/splash/presentation/pages/splash_page.dart';
import '../../features/home/presentation/pages/home_page.dart';
import '../../features/booking/presentation/pages/name_screen.dart';
import '../../features/booking/presentation/pages/wheels_screen.dart';
import '../../features/booking/presentation/pages/vehicle_type_screen.dart';

class AppRoutes {
  static const String splash = '/';
  static const String home = '/home';
  static const String name = '/name';
  static const String wheels = '/wheels';
  static const String vehicleType = '/vehicle-type';

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return MaterialPageRoute(builder: (_) => const SplashPage());
      case home:
        return MaterialPageRoute(builder: (_) => const HomePage());
      case name:
        return MaterialPageRoute(builder: (_) => const NameScreen());
      case wheels:
        return MaterialPageRoute(builder: (_) => const WheelsScreen());
      case vehicleType:
        return MaterialPageRoute(builder: (_) => const VehicleTypeScreen());
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(child: Text('No route defined for ${settings.name}')),
          ),
        );
    }
  }
}
