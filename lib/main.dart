import 'package:flutter/material.dart';
import 'screens/upload_screen.dart';

void main() {
  runApp(const AIProjectAnalysisApp());
}

class AIProjectAnalysisApp extends StatelessWidget {
  const AIProjectAnalysisApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AI Project Analysis',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        fontFamily: '-apple-system, BlinkMacSystemFont, Segoe UI, Roboto',
        scaffoldBackgroundColor: const Color(0xFFF5F7FA),
        useMaterial3: true,
      ),
      home: const UploadScreen(),
    );
  }
}
