import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'counter_logic.dart';
import 'theme_logic.dart';
//import 'home_screen.dart';
import 'main_screen.dart';

class CountApp extends StatelessWidget {
  const CountApp({super.key});

  @override
  Widget build(BuildContext context) {

        bool dark = context.watch<ThemeLogic>().dark;
        Color seedColor = const Color.fromARGB(255, 75, 74, 74);
        Color secondaryColor = const Color.fromARGB(255, 70, 80, 58);
        Color appBarColor = const Color.fromARGB(255, 20, 3, 116);


        double size = context.watch<CounterLogic>().counter.toDouble();

     


    return MaterialApp(
      home: MainScreen(),
      themeMode:dark ? ThemeMode.dark : ThemeMode.light,
      theme: ThemeData(
        brightness: Brightness.light,
        colorScheme: ColorScheme.fromSeed(seedColor: seedColor),
        textTheme: TextTheme(
          bodyMedium: TextStyle(fontSize: 18 + size)),

          floatingActionButtonTheme: FloatingActionButtonThemeData(
          backgroundColor: secondaryColor,
          shape: CircleBorder()
        ),
        appBarTheme: AppBarTheme(
          backgroundColor: appBarColor.withAlpha(200),
          foregroundColor: Colors.white,
        )
  
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: seedColor,
          brightness: Brightness.dark,
          ),
        textTheme: TextTheme(
          bodyMedium: TextStyle(fontSize: 18 + size)),
        floatingActionButtonTheme: FloatingActionButtonThemeData(
          backgroundColor: secondaryColor,
          shape: CircleBorder()
        ),
        appBarTheme: AppBarTheme(
          backgroundColor: appBarColor.withAlpha(250),
          foregroundColor: Colors.white,
        )
        ),
      );
    
  }
}
