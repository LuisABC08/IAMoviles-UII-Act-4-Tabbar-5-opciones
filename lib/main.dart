import 'package:flutter/material.dart';
import 'LasPaginas/inicio.dart';
import 'LasPaginas/planes.dart';
import 'LasPaginas/recetas.dart';
import 'LasPaginas/calendario.dart';
import 'LasPaginas/perfil.dart';

void main() => runApp(const EasyDietApp());

class EasyDietApp extends StatelessWidget {
  const EasyDietApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF212121),
      ),
      home: const MainPage(),
    );
  }
}

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _selectedIndex = 0;

  // Lista de las páginas
  final List<Widget> _paginas = [
    const InicioPage(),
    const PlanesPage(),
    const RecetasPage(),
    const CalendarioPage(),
    const PerfilPage(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF424242),
        title: const Text('EasyDiet'),
        centerTitle: true,
      ),
      body: _paginas[_selectedIndex], // Muestra la página según el índice
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed, // Permite más de 3 iconos con texto
        backgroundColor: const Color(0xFF424242),
        selectedItemColor: const Color(0xFF32CD32), // Verde Lima para el activo
        unselectedItemColor: Colors.white60,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Inicio'),
          BottomNavigationBarItem(icon: Icon(Icons.assignment), label: 'Planes'),
          BottomNavigationBarItem(icon: Icon(Icons.restaurant), label: 'Recetas'),
          BottomNavigationBarItem(icon: Icon(Icons.calendar_today), label: 'Calendario'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Perfil'),
        ],
      ),
    );
  }
}