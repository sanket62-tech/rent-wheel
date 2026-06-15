import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../core/constants/app_colors.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: const BoxDecoration(gradient: AppColors.splashGradient),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: SizedBox(
                      width: 28,
                      height: 28,
                      child: SvgPicture.asset(
                        'assets/img/logo.svg',
                        placeholderBuilder: (_) => const Icon(
                          Icons.directions_car_filled,
                          color: AppColors.primary,
                          size: 28,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 14),
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Rent Wheel',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'Guest User',
                        style: TextStyle(color: Colors.white70, fontSize: 13),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            _drawerItem(context, Icons.person_outline, 'My Profile'),
            _drawerItem(context, Icons.event_note_outlined, 'My Bookings'),
            _drawerItem(context, Icons.favorite_border, 'Favorites'),
            _drawerItem(context, Icons.payment_outlined, 'Payment Methods'),
            _drawerItem(context, Icons.notifications_none, 'Notifications'),
            _drawerItem(context, Icons.settings_outlined, 'Settings'),
            _drawerItem(context, Icons.help_outline, 'Help & Support'),
            const Spacer(),
            const Divider(height: 1),
            _drawerItem(context, Icons.logout, 'Logout', color: Colors.redAccent),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }

  Widget _drawerItem(BuildContext context, IconData icon, String label, {Color? color}) {
    return ListTile(
      leading: Icon(icon, color: color ?? AppColors.primary),
      title: Text(
        label,
        style: TextStyle(color: color, fontWeight: FontWeight.w500),
      ),
      onTap: () {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('$label tapped'), duration: const Duration(seconds: 1)),
        );
      },
    );
  }
}
