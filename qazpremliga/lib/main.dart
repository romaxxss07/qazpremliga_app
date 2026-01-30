import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'data/providers/mongodb_service.dart';
import 'screens/main_layout.dart'; 
import 'screens/auth/login_screen.dart'; // Убедись, что путь к логину верный

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  
  // Подключаемся к MongoDB Atlas
  await MongoService.connect();

  runApp(
    EasyLocalization(
      supportedLocales: const [Locale('kk'), Locale('ru'), Locale('en')],
      path: 'assets/translations',
      fallbackLocale: const Locale('kk'),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  ThemeMode _themeMode = ThemeMode.dark;
  bool _isLoggedIn = false; // Состояние авторизации

  // Функция переключения темы
  void _toggleTheme() {
    setState(() {
      _themeMode = _themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    });
  }

  // Функция, которую вызовет LoginScreen при успехе
  void _handleLoginSuccess() {
    setState(() {
      _isLoggedIn = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: context.locale,
      
      // Светлая тема
      theme: ThemeData(
        brightness: Brightness.light,
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
        ),
      ),

      // Темная тема
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0F171E),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF1C252E),
          foregroundColor: Colors.white,
        ),
      ),

      themeMode: _themeMode,

      // Если НЕ залогинен — показываем вход, если залогинен — главный экран
      home: _isLoggedIn 
          ? MainLayout(onThemeToggle: _toggleTheme) 
          : LoginScreen(onLoginSuccess: _handleLoginSuccess),
    );
  }
}