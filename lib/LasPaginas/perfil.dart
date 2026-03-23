import 'package:flutter/material.dart';

class PerfilPage extends StatelessWidget {
  const PerfilPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const CircleAvatar(
            radius: 50,
            backgroundColor: Color(0xFF32CD32),
            child: Icon(Icons.person, size: 60, color: Colors.black),
          ),
          const SizedBox(height: 15),
          const Text(
            'Luis Alberto Cazares Banda',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const Text(
            '8451 calle maduro, Tlaxcala',
            style: TextStyle(color: Colors.white70),
          ),
        ],
      ),
    );
  }
}
