import 'package:flutter/material.dart';
import '../../features/splash/presentation/pages/splash_page.dart';
import '../../features/home/presentation/pages/home_page.dart';
import '../../features/booking/presentation/pages/name_screen.dart';
import '../../features/booking/presentation/pages/wheels_screen.dart';
import '../../features/booking/presentation/pages/vehicle_type_screen.dart';
import '../../features/booking/presentation/pages/vehicle_model_screen.dart';
import '../../features/booking/presentation/pages/rental_date_screen.dart';
import '../../features/booking/presentation/pages/booking_summary_screen.dart';

class AppRoutes {
  static const String splash = '/';
  static const String home = '/home';
  static const String name = '/name';
  static const String wheels = '/wheels';
  static const String vehicleType = '/vehicle-type';
  static const String vehicleModel = '/vehicle-model';
  static const String rentalDate = '/rental-date';
  static const String bookingSummary = '/booking-summary';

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
        final wheels = settings.arguments as int? ?? 2;
        return MaterialPageRoute(builder: (_) => VehicleTypeScreen(wheels: wheels));
      case vehicleModel:
        final vehicleTypeId = settings.arguments as String? ?? '';
        return MaterialPageRoute(
          builder: (_) => VehicleModelScreen(vehicleTypeId: vehicleTypeId),
        );
      case rentalDate:
        return MaterialPageRoute(builder: (_) => const RentalDateScreen());
      case bookingSummary:
        final bookingId = settings.arguments as int?;
        return MaterialPageRoute(builder: (_) => BookingSummaryScreen(bookingId: bookingId));
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(child: Text('No route defined for ${settings.name}')),
          ),
        );
    }
  }
}
