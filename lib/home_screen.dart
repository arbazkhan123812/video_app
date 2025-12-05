import 'package:flutter/material.dart';
import 'package:video_app/call_page.dart'; // Import your CallPage
import 'dart:math';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _callIDController = TextEditingController();

  @override
  void dispose() {
    _callIDController.dispose();
    super.dispose();
  }

  void _joinCall() {
    String callID = _callIDController.text.trim();

    if (callID.isEmpty) {
      // Generate a random callID if none is provided
      callID = "call_${Random().nextInt(100000)}";
    }

    // Random userID for Zego
    String userID = "user_${Random().nextInt(10000)}";

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => CallPage(
          callID: callID,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Zego Video Call Home")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: _callIDController,
              decoration: const InputDecoration(
                labelText: "Call ID (Optional)",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: _joinCall,
              child: const Text("Start / Join Call"),
            )
          ],
        ),
      ),
    );
  }
}
