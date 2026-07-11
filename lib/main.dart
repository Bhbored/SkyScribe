import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:skyscribe/core/theme/theme_selector.dart';
import 'package:skyscribe/domain/providers/theme_mode_provider.dart';
import 'package:skyscribe/features/screens/dashboard/dashboard_screen.dart';

void main() async {
  await dotenv.load();
  runApp(ProviderScope(child: SkyscribeApp()));
}

class SkyscribeApp extends ConsumerWidget {
  const SkyscribeApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeSelector.light(),
      darkTheme: ThemeSelector.dark(),
      themeMode: themeMode.value,
      builder: (context, child) {
        return SafeArea(top: false, child: child ?? const SizedBox.shrink());
      },
      home: const DashboardScreen(),
    );
  }
}
