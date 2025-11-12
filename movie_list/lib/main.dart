import 'package:flutter/material.dart';
import 'pages/home_page.dart';


void main() {
  runApp(const MoviesApp());
}


class MoviesApp extends StatelessWidget {
  const MoviesApp({super.key});


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Movies App',
      theme: ThemeData(
        primarySwatch: Colors.blueGrey,
        useMaterial3: true,
      ),
      home: const MoviesHomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}