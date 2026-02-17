import 'package:flutter/material.dart';
import 'package:responsive/mobile_widget.dart';
import 'package:responsive/web_widget.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;

    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          if (constraints.maxWidth < 600) {
            return const MobileWidget();
          } else {
            return const WebWidget();
          }
        },
      ),
    );
  }
}