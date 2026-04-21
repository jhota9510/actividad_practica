import 'dart:html';

import 'package:flutter/material.dart';

class RegistroForm extends StatefulWidget {
  const RegistroForm({super.key});

  @override
  State<StatefulWidget> createState() => _RegistroForm();
}

class _RegistroForm extends State<RegistroForm> {
  final _formKey = GlobalKey<FormState>();
  final fullNameController = TextEditingController();
  final phoneController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Registro")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: fullNameController,
                decoration:
                    const InputDecoration(labelText: " Nombre Completo"),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Ingrese Nombre";
                  }
                  if (value!.length > 10) {
                    return "Máximo 10 Caracteres";
                  }
                  if (value!.length < 6) {
                    return "Mínimo 6 Caracteres";
                  }
                  return null;
                },
              ),
              const SizedBox(
                height: 20,
              ),
              TextFormField(
                controller: phoneController,
                decoration:
                    const InputDecoration(labelText: "Numero de telefono"),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Ingrese Numero Telefonico";
                  }
                  if (int.tryParse(value!) == null) {
                    return " Solo numeros permitidos";
                  }
                  return null;
                },
              ),
              const SizedBox(
                height: 20,
              ),
              ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      print("Nombre: ${fullNameController.text.toUpperCase()}");
                      print(
                          "Numero Telefonico : ${phoneController.text.toUpperCase()}");
                    }
                  },
                  child: const Text("Enviar")),
              const SizedBox(
                height: 20,
              ),
              ElevatedButton(
                  onPressed: () {
                    fullNameController.clear();
                    phoneController.clear();
                  },
                  child: const Text("Limpiar"))
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    fullNameController.dispose();
    phoneController.dispose();
    super.dispose();
  }
}
