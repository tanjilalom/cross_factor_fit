import '../../../../core/widgets/app_icon.dart';
import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../home/presentation/screens/home_screen.dart';
import '../../../train/presentation/screens/train_screen.dart';
import '../../../fuel/presentation/screens/fuel_screen.dart';
import '../../../recover/presentation/screens/recover_screen.dart';
import '../../../profile/presentation/screens/profile_screen.dart';

class MainShellScreen extends StatefulWidget {
  const MainShellScreen({super.key});

  @override
  State<MainShellScreen> createState() => _MainShellScreenState();
}

class _MainShellScreenState extends State<MainShellScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = const [
    HomeScreen(),
    TrainScreen(),
    FuelScreen(),
    RecoverScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          border: Border(
            top: BorderSide(color: AppColors.borderSubtle, width: 1.0),
          ),
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
          items: const [
            BottomNavigationBarItem(
              icon: AppIcon(Icons.home_outlined),
              activeIcon: AppIcon(Icons.home),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: AppIcon(Icons.fitness_center_outlined),
              activeIcon: AppIcon(Icons.fitness_center),
              label: 'Train',
            ),
            BottomNavigationBarItem(
              icon: AppIcon(Icons.water_drop_outlined),
              activeIcon: AppIcon(Icons.water_drop),
              label: 'Fuel',
            ),
            BottomNavigationBarItem(
              icon: AppIcon(Icons.nightlight_round_outlined),
              activeIcon: AppIcon(Icons.nightlight_round),
              label: 'Recover',
            ),
            BottomNavigationBarItem(
              icon: AppIcon(Icons.person_outline),
              activeIcon: AppIcon(Icons.person),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}
