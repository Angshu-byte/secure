import 'package:flutter/material.dart';
import 'package:responsive/responsive/desktop_body.dart';
import 'package:responsive/responsive/mobile_body.dart';
import 'package:responsive/responsive/responsive_layout.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: const ResponsiveUIDesign(),
    );
  }
}

class ResponsiveUIDesign extends StatefulWidget {
  const ResponsiveUIDesign({super.key});

  @override
  State<ResponsiveUIDesign> createState() => _ResponsiveUIDesignState();
}

class _ResponsiveUIDesignState extends State<ResponsiveUIDesign> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ResponsiveLayout(mobileBody: MobileBody(), desktopBody: DesktopBody()),
    );
  }
}
