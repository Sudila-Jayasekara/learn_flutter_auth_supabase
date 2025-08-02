import 'package:boarding/core/router/app_router.dart';
import 'package:boarding/core/theme/theme.dart';
import 'package:boarding/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:boarding/init_dependencies.dart';
import 'package:dynamic_color/dynamic_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initDependencies();
  runApp(
    MultiBlocProvider(
      providers: [BlocProvider(create: (_) => serviceLocator<AuthBloc>())],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // return DynamicColorBuilder(
    //   builder: (ColorScheme? lightDynamic, ColorScheme? darkDynamic) {
    //     ColorScheme lightColorScheme;
    //     ColorScheme darkColorScheme;
    //     if (lightDynamic != null && darkDynamic != null) {
    //       lightColorScheme = lightDynamic.harmonized();
    //       darkColorScheme = darkDynamic.harmonized();
    //     } else {
    //       // Fallback to app-defined colors
    //       lightColorScheme = ColorScheme.fromSeed(
    //         seedColor: AppTheme.seedColor,
    //         brightness: Brightness.light,
    //       );
    //       darkColorScheme = ColorScheme.fromSeed(
    //         seedColor: AppTheme.seedColor,
    //         brightness: Brightness.dark,
    //       );
    //     }

    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'Auth App',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      routerConfig: AppRouter.router,
    );
  }
}
