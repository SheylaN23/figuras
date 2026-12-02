import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CampoNumero extends StatelessWidget {
  final TextEditingController base;
  final String titulo;
  
  new({super.key, required this.base, required this.titulo});

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: base,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      inputFormatters: [
        FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*')),
      ],
      decoration: InputDecoration(
        labelText: titulo,
        prefixIcon: Icon(Icons.straighten),
        border: OutlineInputBorder(),
      ),
    );
  }
}
