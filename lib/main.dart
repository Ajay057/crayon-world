import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'models/coloring_state.dart';
import 'screens/start_screen.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => ColoringState(),
      child: const CrayonWorldApp(),
    ),
  );
}

class CrayonWorldApp extends StatelessWidget {
  const CrayonWorldApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Crayon World',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.orange,
        useMaterial3: true,
        textTheme: GoogleFonts.outfitTextTheme(),
      ),
      home: const StartScreen(),
    );
  }
}
