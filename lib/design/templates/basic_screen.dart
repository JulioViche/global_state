import 'package:flutter/material.dart';

class BasicScreen extends StatelessWidget {
  final String title;
  final Widget child;
  final Color? backgroundColor;

  const BasicScreen({
    super.key,
    required this.title,
    required this.child,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        elevation: 0,
      ),
      backgroundColor: backgroundColor ?? Colors.white,
      body: Center(child: child),
    );
  }
}