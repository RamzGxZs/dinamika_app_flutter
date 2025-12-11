import 'package:flutter/material.dart';
import 'package:dinamika_app_flutter/pages/recaps.dart';
import 'package:dinamika_app_flutter/pages/settings.dart';
import 'package:dinamika_app_flutter/pages/home.dart';
// import 'package:dinamika_app_flutter/pages/login.dart';
import 'package:dinamika_app_flutter/pages/transaction.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Dinamika App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.indigo,
        brightness: Brightness.light,
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.indigo,
        brightness: Brightness.dark,
      ),
      themeMode: ThemeMode.system,
      home: const MainShell(),
    );
  }
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;

  final _pages = const [
    HomePage(),
    TransactionPage(),
    RecapsPage(),
    SettingsPage(),
  ];

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final barColor = scheme.surfaceContainerHighest;
    final selected = scheme.primary;
    final unselected = scheme.onSurfaceVariant;

    return Scaffold(
      body: IndexedStack(index: _index, children: _pages),
      bottomNavigationBar: Theme(
        data: Theme.of(context).copyWith(
          bottomNavigationBarTheme: BottomNavigationBarThemeData(
            backgroundColor: barColor,
            selectedItemColor: selected,
            unselectedItemColor: unselected,
            selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w700),
            unselectedLabelStyle: const TextStyle(letterSpacing: 0.2),
            type: BottomNavigationBarType.fixed,
            elevation: 12,
          ),
        ),
        child: ClipRRect(
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(16),
            topRight: Radius.circular(16),
          ),
          child: BottomNavigationBar(
            selectedItemColor: selected,
            unselectedItemColor: unselected,
            currentIndex: _index,
            onTap: (i) => setState(() => _index = i),
            items: const [
              BottomNavigationBarItem(
                icon: Icon(Icons.home_filled),
                label: 'Home',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.monitor_heart_rounded),
                label: 'Txs',
              ),
              BottomNavigationBarItem(icon: Icon(Icons.book), label: 'Recaps'),
              BottomNavigationBarItem(
                icon: Icon(Icons.settings),
                label: 'Settings',
              ),
            ],
            showSelectedLabels: true,
          ),
        ),
      ),
    );
  }
}
