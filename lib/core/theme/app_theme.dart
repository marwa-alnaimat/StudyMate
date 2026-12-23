
import 'package:material_ui/material_ui.dart';

class AppColors {
  static const Color primary = Color(0xFF5B3CC4);
  static const Color primaryDark = Color(0xFF21164D);

  static const Color background = Color(0xFFF6F3FF);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color lavender = Color(0xFFE6DDFB);

  static const Color mint = Color(0xFF9DEBD5);
  static const Color textPrimary = Color(0xFF191638);
  static const Color textSecondary = Color(0xFF77738F);

  static const Color highPriority = Color(0xFFFFA6BC);
  static const Color mediumPriority = Color(0xFFFFC58A);
  static const Color lowPriority = Color(0xFF9DEBD5);
}

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: AppColors.background,

      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary,
        brightness: Brightness.light,
      ).copyWith(
        primary: AppColors.primary,
        secondary: AppColors.mint,
        surface: AppColors.surface,
      ),

      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.background,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
        centerTitle: false,
      ),

      textTheme: const TextTheme(
        headlineLarge: TextStyle(
          color: AppColors.textPrimary,
          fontWeight: FontWeight.bold,
        ),
        titleLarge: TextStyle(
          color: AppColors.textPrimary,
          fontWeight: FontWeight.bold,
        ),
        bodyLarge: TextStyle(
          color: AppColors.textPrimary,
        ),
        bodyMedium: TextStyle(
          color: AppColors.textSecondary,
        ),
      ),
    );
  }
}
