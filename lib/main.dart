import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/theme_viewmodel.dart';
import 'routes/go_router.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: ".env");
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerStatefulWidget {
  const MyApp({super.key});

  @override
  ConsumerState<MyApp> createState() => _MyAppState();
}

class _MyAppState extends ConsumerState<MyApp> {
  @override
  Widget build(BuildContext context) {
    final themeState = ref.watch(themeViewModelProvider);

    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'Dynamic Post App',
      routerConfig: appRouter,
      themeMode: themeState.themeMode,
      theme: AppTheme.lightTheme(
        primaryColor: themeState.primaryColor,
        fontFamily: themeState.fontFamily,
      ),
      darkTheme: AppTheme.darkTheme(
        primaryColor: themeState.primaryColor,
        fontFamily: themeState.fontFamily,
      ),
    );
  }
}
