import 'package:flutter/material.dart';
import 'pages/triangulo.page.dart';
import 'pages/circulo.page.dart';
import 'pages/rectangulo.page.dart';

class AppHome extends StatefulWidget {
  const AppHome({super.key, required this.title});

  final String title;

  @override
  State<AppHome> createState() => _AppHomeState();
}

class _AppHomeState extends State<AppHome> {
  int pagina = 0;

  final List<Widget> _paginas = const [
    TrianguloPage(),
    CirculoPage(),
    RectanguloPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: SingleChildScrollView(
            child: _paginas[pagina],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: pagina,
        selectedItemColor: const Color(0xFF0B5FA5),
        onTap: (index) {
          setState(() {
            pagina = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.change_history),
            label: 'Triángulo',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.circle_outlined),
            label: 'Círculo',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.crop_landscape),
            label: 'Rectángulo',
          ),
        ],
      ),
    );
  }
}