import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:qoutes_inspiration_app/Provider/Qoutes_provider.dart';
import 'package:qoutes_inspiration_app/Screens/Splash_Screen.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => QuoteProvider())],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Quotes Inspiration',
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      themeMode: ThemeMode.system,
      home: const SplashScreen(), // ✅ yaha sirf SplashScreen call karo
    );
  }
}
