import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'theme_mode_provider.g.dart';

@riverpod
class ThemeModeNotifier extends _$ThemeModeNotifier {
  @override
  Future<ThemeMode> build() async => ThemeMode.system;

  Future<void> setTheme(ThemeMode mode) async {
    state = AsyncData(mode);
  }
}
