import 'package:flutter/material.dart';
import 'package:midterm/start/gridstyle_logic.dart';
import 'theme_logic.dart';
import 'package:provider/provider.dart';
import 'favorite_provider.dart';
import 'count_app.dart';
import 'cart_provider.dart';
import 'counter_logic.dart';


Widget stateProvider() {
  return MultiProvider(
    providers: [
      ChangeNotifierProvider(create: (context) => CounterLogic()),
      ChangeNotifierProvider(create: (context) => ThemeLogic()),
      ChangeNotifierProvider(create: (context) => GridstyleLogic()),
      ChangeNotifierProvider(create: (context) => FavoriteProvider()),
      ChangeNotifierProvider(create: (context) => CartProvider()),
    ],
    child: CountApp(),
  ); // MultiProvider
}
