import 'package:flutter/material.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'app_theme.dart';


final themeProvider = StateProvider<ThemeData>((ref) {
  return AppTheme.lightTheme;
});
