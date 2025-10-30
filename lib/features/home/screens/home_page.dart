import 'package:flutter/material.dart';
import '../../auth/screens/login_screen.dart';
import '../../settings/screens/config_page.dart';
import '../../../core/theme/app_theme.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final MyCustomTheme customTheme = Theme.of(
      context,
    ).extension<MyCustomTheme>()!;
    final bool isDark = ThemeManager.isDarkMode();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter Theme App'),
        actions: [
          IconButton(
            icon: Icon(isDark ? Icons.dark_mode : Icons.light_mode),
            onPressed: () {
              ThemeManager.toggleTheme();
            },
          ),
          Switch(
            value: isDark,
            onChanged: (value) {
              ThemeManager.toggleTheme();
            },
          ),
        ],
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Bienvenido',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 40),
              ElevatedButton.icon(
                icon: const Icon(Icons.login),
                label: const Text('Ir a Login'),
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(250, 50),
                ),
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => const LoginScreen(),
                    ),
                  );
                },
              ),
              const SizedBox(height: 16),
              OutlinedButton.icon(
                icon: const Icon(Icons.settings),
                label: const Text('Ir a Config (Tema Local)'),
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size(250, 50),
                ),
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (context) => const ConfigPage()),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
