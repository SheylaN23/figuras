import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CirculoPage extends StatefulWidget {
  const CirculoPage({super.key});

  @override
  State<CirculoPage> createState() => _CirculoPageState();
}

class _CirculoPageState extends State<CirculoPage> {
  final TextEditingController radio = TextEditingController();
  double resultado = 0;

  @override
  void dispose() {
    radio.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Row(
          children: [
            Icon(Icons.circle_outlined, size: 22),
            SizedBox(width: 8),
            Text(
              "Calculadora de Círculo",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        const SizedBox(height: 4),
        const Text(
          "Ingresa el radio para calcular el área o el perímetro",
          style: TextStyle(fontSize: 13, color: Colors.black54),
        ),
        const SizedBox(height: 16),
        TextField(
          controller: radio,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          inputFormatters: [
            FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*')),
          ],
          decoration: const InputDecoration(
            labelText: "Radio",
            prefixIcon: Icon(Icons.radio_button_unchecked),
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            Expanded(
              child: ElevatedButton(
                onPressed: () {
                  if (radio.text.isEmpty) return;
                  double r = double.parse(radio.text);

                  setState(() {
                    resultado = pi * pow(r, 2);
                  });
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0B5FA5),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: const StadiumBorder(),
                ),
                child: const Text("Área"),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: ElevatedButton(
                onPressed: () {
                  if (radio.text.isEmpty) return;
                  double r = double.parse(radio.text);

                  setState(() {
                    resultado = 2 * pi * r;
                  });
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFB7DFF7),
                  foregroundColor: const Color(0xFF0A3A5C),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: const StadiumBorder(),
                ),
                child: const Text("Perímetro"),
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        Align(
          alignment: Alignment.centerRight,
          child: TextButton.icon(
            onPressed: () {
              setState(() {
                radio.clear();
                resultado = 0;
              });
            },
            icon: const Icon(Icons.refresh, color: Color(0xFF0A3A5C)),
            label: const Text(
              "Limpiar",
              style: TextStyle(color: Color(0xFF0A3A5C)),
            ),
          ),
        ),
        const SizedBox(height: 10),
        Text("Resultado: $resultado"),
      ],
    );
  }
}