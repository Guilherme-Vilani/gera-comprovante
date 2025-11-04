import 'package:flutter/material.dart';
import 'package:teste2/pega_dados.dart';
import 'login.dart';

main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: PegaDados(),
    );
  }
}
