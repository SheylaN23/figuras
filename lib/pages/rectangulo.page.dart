import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class RectanguloPage extends StatefulWidget {
  const RectanguloPage({super.key});

  @override
  State<RectanguloPage> createState() => _RectanguloPageState();
}

class _RectanguloPageState extends State<RectanguloPage> {
  final TextEditingController base = TextEditingController();
  final TextEditingController altura = TextEditingController();
  double resultado = 0;

  @override
  void dispose() {
    base.dispose();
    altura.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Row(
          children: [
            Icon(Icons.crop_landscape, size: 22),
            SizedBox(width: 8),
            Text(
              "Calculadora de Rectángulo",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        const SizedBox(height: 4),
        const Text(
          "Ingresa la base y la altura para calcular el área o el perímetro",
          style: TextStyle(fontSize: 13, color: Colors.black54),
        ),
        const SizedBox(height: 16),
        TextField(
          controller: base,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          inputFormatters: [
            FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*')),
          ],
          decoration: const InputDecoration(
            labelText: "Base",
            prefixIcon: Icon(Icons.straighten),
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
          decoration: const InputDecoration(
            labelText: "Altura",
            prefixIcon: Icon(Icons.height),
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            Expanded(
              child: ElevatedButton(
                onPressed: () {
                  if (base.text.isEmpty || altura.text.isEmpty) return;
                  double b = double.parse(base.text);
                  double h = double.parse(altura.text);

                  setState(() {
                    resultado = b * h;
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
                  if (base.text.isEmpty || altura.text.isEmpty) return;
                  double b = double.parse(base.text);
                  double h = double.parse(altura.text);

                  setState(() {
                    resultado = 2 * (b + h);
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
                base.clear();
                altura.clear();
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