import 'package:flutter/material.dart';
import 'package:fingerfin_face/auth_service.dart';
import 'package:fingerfin_face/homepage.dart';

class Authscreen extends StatefulWidget {
  const Authscreen({super.key});

  @override
  State<Authscreen> createState() => _AuthscreenState();
}

class _AuthscreenState extends State<Authscreen> {
  @override
  void initState() {
    super.initState();
    authInit();
  }

  Future<void> authInit() async {
    bool check = await AuthService().authenticateLocally();
    if (check) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const Homepage()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Biometric Login")),
      body: Center(
        child: IconButton(
          onPressed: authInit,
          icon: const Icon(Icons.fingerprint, size: 70),
        ),
      ),
    );
  }
}
