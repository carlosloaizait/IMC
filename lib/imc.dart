import 'package:flutter/material.dart';

class Imc extends StatefulWidget {
  const Imc({super.key});

  @override
  State<Imc> createState() => _ImcState();
}

class _ImcState extends State<Imc> {
  final TextEditingController pesoController = TextEditingController();
  final TextEditingController alturaController = TextEditingController();
  double resultadoimc = 0;

  final _formKey = GlobalKey<FormState>();

  String? _validatorNumero(
    String? value, {
    required int min,
    required int max,
  }) {
    if (value == null || value.isEmpty) {
      return 'El campo no puede estar vacío';
    }

    final num? numero = num.tryParse(value);
    if (numero == null) {
      return 'Debe ingresar un número válido';
    }

    if (numero <= 0) {
      return 'El número debe ser mayor a 0';
    }

    if (numero > max) {
      return 'El número no puede ser mayor que $max';
    }

    return null;
  }

  InputDecoration _inputDecoration() {
    return const InputDecoration(
      border: OutlineInputBorder(),
      contentPadding: EdgeInsets.symmetric(vertical: 18, horizontal: 12),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "IMCAPP",
          style: TextStyle(
            color: Colors.red,
            fontSize: 50,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Padding(
                  padding: EdgeInsets.only(
                    bottom: 40,
                  ), // 🔹 reemplazo del SizedBox
                  child: Text(
                    "VIDA SALUDABLE",
                    style: TextStyle(color: Colors.red, fontSize: 40),
                  ),
                ),

                // Peso
                Padding(
                  padding: const EdgeInsets.only(bottom: 40),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text("Peso (kg)", style: TextStyle(fontSize: 20)),
                      const SizedBox(width: 20),
                      SizedBox(
                        width: 200,
                        child: TextFormField(
                          controller: pesoController,
                          keyboardType: TextInputType.number,
                          decoration: _inputDecoration(),
                          validator: (value) => _validatorNumero(
                            value,
                            min: 1,
                            max: 500,
                          ), // 🔹 ajusté max realista
                        ),
                      ),
                    ],
                  ),
                ),

                // Altura
                Padding(
                  padding: const EdgeInsets.only(bottom: 50),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        "Altura (mts)",
                        style: TextStyle(fontSize: 20),
                      ),
                      const SizedBox(width: 10),
                      SizedBox(
                        width: 200,
                        child: TextFormField(
                          controller: alturaController,
                          keyboardType: TextInputType.number,
                          decoration: _inputDecoration(),
                          validator: (value) =>
                              _validatorNumero(value, min: 1, max: 3),
                        ),
                      ),
                    ],
                  ),
                ),

                // Resultado IMC
                Padding(
                  padding: const EdgeInsets.only(bottom: 40),
                  child: Text(
                    "Tu IMC es: ${resultadoimc.toStringAsFixed(2)}",
                    style: const TextStyle(fontSize: 30),
                  ),
                ),

                // Botón Calcular
                SizedBox(
                  width: 150,
                  child: ElevatedButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        final peso = double.parse(pesoController.text);
                        final altura = double.parse(alturaController.text);
                        final calculoimc = peso / (altura * altura);
                        setState(() {
                          resultadoimc = calculoimc;
                        });
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.black,
                      shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.zero,
                        side: BorderSide(color: Colors.black, width: 3),
                      ),
                    ),
                    child: const Text(
                      'Calcular',
                      style: TextStyle(fontSize: 30),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
