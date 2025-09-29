import 'package:flutter/material.dart';
import '../widgets/custom_button.dart';
import '../widgets/header.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Home Page")),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [
          Header(title: "Welcome to Clean Flutter"),
          SizedBox(height: 20),
          CustomButton(text: "Go to Profile"),
        ],
      ),
    );
  }
}
