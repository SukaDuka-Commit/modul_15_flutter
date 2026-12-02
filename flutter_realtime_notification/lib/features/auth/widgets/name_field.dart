import 'package:flutter/material.dart';

class NameField extends StatelessWidget {
  const NameField({super.key, required this.controller});

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      decoration: const InputDecoration(
        labelText: 'Nama Anda',
        border: OutlineInputBorder(),
      ),
    );
  }
}
