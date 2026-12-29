import 'package:flutter/material.dart';
import 'theme.dart';
import 'screens/converter_tab.dart';
import 'screens/cgpa_tab.dart';

void main() => runApp(const CalculatorApp());

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: buildTheme(Brightness.dark),
      home: DefaultTabController(
        length: 2,
        child: Scaffold(
          appBar: AppBar(
            title: const Text('Student Toolkit'),
            bottom: const TabBar(
              tabs: [
                Tab(text: 'Converter'),
                Tab(text: 'CGPA'),
              ],
            ),
          ),
          body: const TabBarView(
            children: [ConverterTab(), CgpaTab()],
          ),
        ),
      ),
    );
  }
}