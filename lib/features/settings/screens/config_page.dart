import 'package:flutter/material.dart';

class ConfigPage extends StatelessWidget {
  const ConfigPage({super.key});

  @override
  Widget build(BuildContext context) {
    final originalTheme = Theme.of(context);
    final localTheme = originalTheme.copyWith(
      colorScheme: originalTheme.colorScheme.copyWith(
        primary: Colors.purple,
        secondary: Colors.amber,
        background: Colors.purple[50],
      ),
      appBarTheme: originalTheme.appBarTheme.copyWith(
        backgroundColor: Colors.purple,
        foregroundColor: Colors.white,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.amber,
          foregroundColor: Colors.black,
        ),
      ),
    );

    return Theme(
      data: localTheme,
      child: Scaffold(
        appBar: AppBar(title: const Text('Configuración (Tema Local)')),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'Esta pantalla tiene un tema local.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 18),
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: () {},
                  child: const Text('Botón con Tema Local'),
                ),
                const SizedBox(height: 16),
                Card(
                  child: const Padding(
                    padding: EdgeInsets.all(16.0),
                    child: Text(
                      'Esta tarjeta usa el color de superficie del tema local.',
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {},
          child: const Icon(Icons.palette),
        ),
      ),
    );
  }
}
