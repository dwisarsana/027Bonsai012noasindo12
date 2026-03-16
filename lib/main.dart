import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';
import 'services/shared_preferences_service.dart';
import 'screens/home_screen.dart';
import 'screens/history_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/production_screen.dart';

void main() {
  runApp(
    Provider<SharedPreferencesService>(
      create: (_) => SharedPreferencesService(),
      child: const BonsaiApp(),
    ),
  );
}

class BonsaiApp extends StatelessWidget {
  const BonsaiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const CupertinoApp(
      title: 'Bonsai AI',
      debugShowCheckedModeBanner: false,
      theme: CupertinoThemeData(
        primaryColor: Color(0xFF6F8F72), // Bamboo Green
        scaffoldBackgroundColor: Color(0xFFF4F1EA), // Zen Sand
        barBackgroundColor: Color(0xFFE6E1D8), // Soft Stone
        textTheme: CupertinoTextThemeData(
          primaryColor: Color(0xFF2C2C2E), // Ink Black
          textStyle: TextStyle(
            color: Color(0xFF2C2C2E),
            fontFamily: '.SF Pro Text',
          ),
        ),
      ),
      home: MainTabScaffold(),
    );
  }
}

class MainTabScaffold extends StatefulWidget {
  const MainTabScaffold({super.key});

  @override
  State<MainTabScaffold> createState() => _MainTabScaffoldState();
}

class _MainTabScaffoldState extends State<MainTabScaffold> {
  int _currentIndex = 0;

  void _navigateToCreate() {
    setState(() {
      _currentIndex = 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoTabScaffold(
      tabBar: CupertinoTabBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        activeColor: const Color(0xFF6F8F72), // Bamboo Green
        inactiveColor: const Color(0xFF8FAE87), // Moss Green (used as inactive for subtle contrast)
        backgroundColor: const Color(0xE6E6E1D8), // Soft Stone with some transparency
        items: const [
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.add_circled),
            label: 'Create',
          ),
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.time),
            label: 'History',
          ),
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.settings),
            label: 'Settings',
          ),
        ],
      ),
      tabBuilder: (context, index) {
        return CupertinoTabView(
          builder: (context) {
            switch (index) {
              case 0:
                return HomeScreen(onCreateBonsai: _navigateToCreate);
              case 1:
                return const ProductionScreen();
              case 2:
                return const HistoryScreen();
              case 3:
                return const SettingsScreen();
              default:
                return HomeScreen(onCreateBonsai: _navigateToCreate);
            }
          },
        );
      },
    );
  }
}
