import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:numbergeneratorgame/pages/gamepage.dart';
import 'package:numbergeneratorgame/pages/game_page.dart';


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Gamepage(),
      debugShowCheckedModeBanner: false,
    );
  }
}