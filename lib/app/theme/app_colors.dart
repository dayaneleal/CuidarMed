import 'package:flutter/material.dart';

class AppPalette {
  const AppPalette({
    required this.primary,
    required this.onPrimary,
    required this.primaryContainer,
    required this.onPrimaryContainer,
    required this.secondary,
    required this.onSecondary,
    required this.secondaryContainer,
    required this.onSecondaryContainer,
    required this.tertiary,
    required this.onTertiary,
    required this.tertiaryContainer,
    required this.onTertiaryContainer,
    required this.background,
    required this.surface,
    required this.surfaceContainerLowest,
    required this.surfaceContainerLow,
    required this.surfaceContainer,
    required this.surfaceContainerHigh,
    required this.surfaceContainerHighest,
    required this.onSurface,
    required this.onSurfaceVariant,
    required this.outline,
    required this.outlineVariant,
    required this.success,
    required this.onSuccess,
    required this.successContainer,
    required this.onSuccessContainer,
    required this.error,
    required this.onError,
    required this.errorContainer,
    required this.onErrorContainer,
    required this.brandAmber,
    required this.brandCoral,
    required this.brandTeal,
  });

  final Color primary;
  final Color onPrimary;
  final Color primaryContainer;
  final Color onPrimaryContainer;
  final Color secondary;
  final Color onSecondary;
  final Color secondaryContainer;
  final Color onSecondaryContainer;
  final Color tertiary;
  final Color onTertiary;
  final Color tertiaryContainer;
  final Color onTertiaryContainer;
  final Color background;
  final Color surface;
  final Color surfaceContainerLowest;
  final Color surfaceContainerLow;
  final Color surfaceContainer;
  final Color surfaceContainerHigh;
  final Color surfaceContainerHighest;
  final Color onSurface;
  final Color onSurfaceVariant;
  final Color outline;
  final Color outlineVariant;
  final Color success;
  final Color onSuccess;
  final Color successContainer;
  final Color onSuccessContainer;
  final Color error;
  final Color onError;
  final Color errorContainer;
  final Color onErrorContainer;
  final Color brandAmber;
  final Color brandCoral;
  final Color brandTeal;

  static const light = AppPalette(
    primary: AppColors.primary,
    onPrimary: AppColors.onPrimary,
    primaryContainer: AppColors.primaryContainer,
    onPrimaryContainer: AppColors.onPrimaryContainer,
    secondary: AppColors.secondary,
    onSecondary: AppColors.onSecondary,
    secondaryContainer: AppColors.secondaryContainer,
    onSecondaryContainer: AppColors.onSecondaryContainer,
    tertiary: AppColors.tertiary,
    onTertiary: AppColors.onTertiary,
    tertiaryContainer: AppColors.tertiaryContainer,
    onTertiaryContainer: AppColors.onTertiaryContainer,
    background: AppColors.surfaceContainerLowest,
    surface: AppColors.surfaceContainerLowest,
    surfaceContainerLowest: AppColors.surfaceContainerLowest,
    surfaceContainerLow: AppColors.surfaceContainerLow,
    surfaceContainer: AppColors.surfaceContainer,
    surfaceContainerHigh: AppColors.surfaceContainerHigh,
    surfaceContainerHighest: AppColors.surfaceContainerHighest,
    onSurface: AppColors.onSurface,
    onSurfaceVariant: AppColors.onSurfaceVariant,
    outline: AppColors.outline,
    outlineVariant: AppColors.outlineVariant,
    success: AppColors.success,
    onSuccess: AppColors.onSuccess,
    successContainer: AppColors.successContainer,
    onSuccessContainer: AppColors.onSuccessContainer,
    error: AppColors.error,
    onError: AppColors.onError,
    errorContainer: AppColors.errorContainer,
    onErrorContainer: AppColors.onErrorContainer,
    brandAmber: AppColors.brandAmber,
    brandCoral: AppColors.brandCoral,
    brandTeal: AppColors.brandTeal,
  );

  static const dark = AppPalette(
    primary: Color(0xFF71D5E5),
    onPrimary: Color(0xFF00363D),
    primaryContainer: Color(0xFF3BA5B5),
    onPrimaryContainer: Color(0xFFE0F7FA),
    secondary: Color(0xFFFFB2BF),
    onSecondary: Color(0xFF640528),
    secondaryContainer: Color(0xFF86233F),
    onSecondaryContainer: Color(0xFFFFD9E0),
    tertiary: Color(0xFFFFB961),
    onTertiary: Color(0xFF472A00),
    tertiaryContainer: Color(0xFFCB8A34),
    onTertiaryContainer: Color(0xFFFFE5C3),
    background: Color(0xFF061619),
    surface: Color(0xFF061619),
    surfaceContainerLowest: Color(0xFF021014),
    surfaceContainerLow: Color(0xFF0E1E21),
    surfaceContainer: Color(0xFF132225),
    surfaceContainerHigh: Color(0xFF1D2C30),
    surfaceContainerHighest: Color(0xFF28373B),
    onSurface: Color(0xFFD5E5EA),
    onSurfaceVariant: Color(0xFFBDC9CB),
    outline: Color(0xFF879395),
    outlineVariant: Color(0xFF3E494B),
    success: Color(0xFF5CD5A8),
    onSuccess: Color(0xFF003826),
    successContainer: Color(0xFF0B4632),
    onSuccessContainer: Color(0xFFD3F4E6),
    error: Color(0xFFFFB4AB),
    onError: Color(0xFF690005),
    errorContainer: Color(0xFF93000A),
    onErrorContainer: Color(0xFFFFDAD6),
    brandAmber: Color(0xFFE4A048),
    brandCoral: Color(0xFFE86F8A),
    brandTeal: Color(0xFF3BA5B5),
  );
}

abstract class AppColors {
  static AppPalette of(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? AppPalette.dark
        : AppPalette.light;
  }

  static const primary = Color(0xFF006875);
  static const onPrimary = Color(0xFFFFFFFF);
  static const primaryContainer = Color(0xFF3BA5B5);
  static const onPrimaryContainer = Color(0xFF00363D);

  static const secondary = Color(0xFFA23954);
  static const onSecondary = Color(0xFFFFFFFF);
  static const secondaryContainer = Color(0xFFFF819C);
  static const onSecondaryContainer = Color(0xFF761634);

  static const tertiary = Color(0xFF865300);
  static const onTertiary = Color(0xFFFFFFFF);
  static const tertiaryContainer = Color(0xFFCB8A34);
  static const onTertiaryContainer = Color(0xFF462900);

  static const background = Color(0xFFEFFCFF);
  static const surface = Color(0xFFFFFFFF);
  static const surfaceContainerLowest = Color(0xFFFFFFFF);
  static const surfaceContainerLow = Color(0xFFE6F7FB);
  static const surfaceContainer = Color(0xFFE0F1F5);
  static const surfaceContainerHigh = Color(0xFFDAEBF0);
  static const surfaceContainerHighest = Color(0xFFD5E5EA);

  static const onSurface = Color(0xFF0E1E21);
  static const onSurfaceVariant = Color(0xFF3E494B);
  static const outline = Color(0xFF6E797B);
  static const outlineVariant = Color(0xFFBDC9CB);

  static const success = Color(0xFF1F7A5C);
  static const onSuccess = Color(0xFFFFFFFF);
  static const successContainer = Color(0xFFD3F4E6);
  static const onSuccessContainer = Color(0xFF0B4632);

  static const error = Color(0xFFBA1A1A);
  static const onError = Color(0xFFFFFFFF);
  static const errorContainer = Color(0xFFFFDAD6);
  static const onErrorContainer = Color(0xFF93000A);

  static const brandAmber = Color(0xFFE4A048);
  static const brandCoral = Color(0xFFE86F8A);
  static const brandTeal = Color(0xFF3BA5B5);

  static const darkBackground = Color(0xFF061619);
  static const darkSurface = Color(0xFF061619);
  static const darkOnSurface = Color(0xFFD5E5EA);
}
