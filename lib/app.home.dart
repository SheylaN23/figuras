import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AppHome extends StatefulWidget {
  const AppHome({super.key, required this.title});

  final String title;

  @override
  State<AppHome> createState() => _AppHomeState();
}

class _AppHomeState extends State<AppHome> {
  final TextEditingController base = TextEditingController();
  final TextEditingController altura = TextEditingController();
  double resultado = 0;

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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text("Triangulo"),
                const SizedBox(height: 16),
                TextField(
                  controller: base,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*')),
                  ],
                  decoration: InputDecoration(
                    labelText: "Base",
                    prefixIcon: const Icon(Icons.straighten),
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: altura,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*')),
                  ],
                  decoration: InputDecoration(
                    labelText: "Altura",
                    prefixIcon: const Icon(Icons.height),
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton.icon(
                      onPressed: () {
                        if (base.text.isEmpty || altura.text.isEmpty) return;
                        double b = double.parse(base.text);
                        double h = double.parse(altura.text);

                        setState(() {
                          resultado = (b * h) / 2;
                        });
                      },
                      icon: const Icon(Icons.square_foot),
                      label: const Text("Area"),
                    ),
                    ElevatedButton.icon(
                      onPressed: () {
                        if (base.text.isEmpty || altura.text.isEmpty) return;
                        double b = double.parse(base.text);
                        double h = double.parse(altura.text);

                        setState(() {
                          // Perímetro para triángulo rectángulo (base + altura + hipotenusa)
                          // Si tu profe pide triángulo equilátero, cambia esta línea por: resultado = 3 * b;
                          double hipotenusa = sqrt(pow(b, 2) + pow(h, 2));
                          resultado = b + h + hipotenusa;
                        });
                      },
                      icon: const Icon(Icons.change_history),
                      label: const Text("Périmetro"),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text("Resultado: $resultado"),
              ],
            ),
          ),
        ),
      ),
    );
  }
}