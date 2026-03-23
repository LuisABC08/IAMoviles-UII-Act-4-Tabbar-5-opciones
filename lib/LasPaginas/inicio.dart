import 'package:flutter/material.dart';

class InicioPage extends StatelessWidget {
  const InicioPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Image.network(
        'https://images.unsplash.com/photo-1490645935967-10de6ba17061?w=400',
        width: 250,
        height: 250,
      ),
    );
  }
}
