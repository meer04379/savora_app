import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:savora_app/pages/splash_screen.dart';
import 'package:savora_app/theme/theme.dart';
import 'package:savora_app/provider/cart_provider.dart';
import 'package:savora_app/provider/favorite_provider.dart';

void main() => runApp(
  MultiProvider(
    providers: [
      ChangeNotifierProvider(create: (context) => CartProvider()),
      ChangeNotifierProvider(create: (context) => FavoriteProvider()),
    ],
    child: MyApp(),
  ),
);

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: SplashScreen(),
    );
  }
}