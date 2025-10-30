import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ThemeManager {
  static final ValueNotifier<ThemeMode> themeModeNotifier = ValueNotifier(
    ThemeMode.light,
  );

  static bool isDarkMode() {
    return themeModeNotifier.value == ThemeMode.dark;
  }

  static void toggleTheme() {
    themeModeNotifier.value = isDarkMode() ? ThemeMode.light : ThemeMode.dark;
  }
}

class AppTheme {
  // --- Tema Claro ---
  static final ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.blue,
      brightness: Brightness.light,
    ),
    scaffoldBackgroundColor: Colors.grey[100],
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.blue[600],
      foregroundColor: Colors.white,
    ),
    textTheme: GoogleFonts.interTextTheme(ThemeData.light().textTheme),
    // 3. Investigar cómo extender ThemeExtension
    extensions: const [MyCustomTheme.light],
  );

  static final ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.blue,
      brightness: Brightness.dark,
    ),
    scaffoldBackgroundColor: Colors.grey[900],
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.grey[850],
      foregroundColor: Colors.white,
    ),
    textTheme: GoogleFonts.interTextTheme(ThemeData.dark().textTheme),
    extensions: const [MyCustomTheme.dark],
  );
}

@immutable
class MyCustomTheme extends ThemeExtension<MyCustomTheme> {
  const MyCustomTheme({required this.successColor, required this.dangerColor});

  final Color? successColor;
  final Color? dangerColor;

  // Tema claro para la extensión
  static const light = MyCustomTheme(
    successColor: Colors.green,
    dangerColor: Colors.red,
  );

  // Tema oscuro para la extensión
  static const dark = MyCustomTheme(
    successColor: Colors.greenAccent,
    dangerColor: Colors.redAccent,
  );

  @override
  MyCustomTheme copyWith({Color? successColor, Color? dangerColor}) {
    return MyCustomTheme(
      successColor: successColor ?? this.successColor,
      dangerColor: dangerColor ?? this.dangerColor,
    );
  }

  @override
  MyCustomTheme lerp(ThemeExtension<MyCustomTheme>? other, double t) {
    if (other is! MyCustomTheme) {
      return this;
    }
    return MyCustomTheme(
      successColor: Color.lerp(successColor, other.successColor, t),
      dangerColor: Color.lerp(dangerColor, other.dangerColor, t),
    );
  }
}
