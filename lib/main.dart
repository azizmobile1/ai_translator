import 'package:ai_translater/core/di/service_locator.dart';
import 'package:ai_translater/core/utils/app_theme.dart';
import 'package:ai_translater/features/translate/presentation/screens/history_screen.dart';
import 'package:ai_translater/features/translate/presentation/screens/phrasebook_screen.dart';
import 'package:ai_translater/features/translate/presentation/screens/profile_screen.dart';
import 'package:ai_translater/features/translate/presentation/screens/translate_screen.dart';
import 'package:ai_translater/features/translate/presentation/state/translation_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await initDependencies();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<TranslationCubit>(
          create: (_) => sl<TranslationCubit>(),
        ),
      ],
      child: MaterialApp(
        title: 'AI Language Learning',
        debugShowCheckedModeBanner: false,
        theme: AppThemes.lightTheme,
        darkTheme: AppThemes.darkTheme,
        themeMode: ThemeMode.system,
        initialRoute: '/',
        routes: {
          '/': (context) => const TranslateScreen(),
          '/phrasebook': (context) => const PhrasebookScreen(),
          '/history': (context) => const HistoryScreen(),
          '/profile': (context) => const ProfileScreen(),
        },
      ),
    );
  }
}
