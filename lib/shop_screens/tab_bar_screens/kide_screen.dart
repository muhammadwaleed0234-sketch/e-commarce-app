import 'package:flutter/material.dart';

class KideScreen extends StatefulWidget {
  const KideScreen({super.key});

  @override
  State<KideScreen> createState() => _KideScreenState();
}

class _KideScreenState extends State<KideScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Text("this is kids screen"),
    );
  }
}
