import 'package:flutter/material.dart';

class Sueldo extends StatefulWidget {
  const Sueldo({super.key});

  @override
  State<Sueldo> createState() => _SueldoState();
}

class _SueldoState extends State<Sueldo> {
  final TextEditingController nombreController = TextEditingController();
  final TextEditingController horasController = TextEditingController();
  final TextEditingController valorhoraController = TextEditingController();
  double resultadosueldo = 0;
  String empleado = '-';

  final _formKey = GlobalKey<FormState>();

  String? _validatorNombre(String? value) {
    if (value == null || value.isEmpty) {
      return 'El nombre no puede estar vacío';
    }
    final regex = RegExp(r'^[a-zA-Z\s]+$');
    if (!regex.hasMatch(value)) {
      return 'El nombre solo puede contener letras';
    }
    return null;
  }

  String? _validatorHoras(String? value) {
    if (value == null || value.isEmpty) {
      return 'Las horas no pueden estar vacías';
    }
    final num? numero = num.tryParse(value);
    if (numero == null) {
      return 'Debe ingresar un número válido';
    }
    if (numero < 0) {
      return 'Las horas no pueden ser negativas';
    }
    return null;
  }

  String? _validatorValorHora(String? value) {
    if (value == null || value.isEmpty) {
      return 'El valor de la hora no puede estar vacío';
    }
    final num? numero = num.tryParse(value);
    if (numero == null) {
      return 'Debe ingresar un número válido';
    }
    if (numero <= 0) {
      return 'El valor de la hora debe ser mayor que 0';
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
          "APP SUELDO",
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
                    "CALCULA SUELDO !",
                    style: TextStyle(color: Colors.red, fontSize: 40),
                  ),
                ),

                // Nombre
                Padding(
                  padding: const EdgeInsets.only(
                    bottom: 40,
                  ), // 🔹 espaciado entre bloques
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        "Nombre Empleado",
                        style: TextStyle(fontSize: 20),
                      ),
                      const SizedBox(width: 20),
                      SizedBox(
                        width: 220,
                        child: TextFormField(
                          controller: nombreController,
                          keyboardType: TextInputType.text,
                          decoration: _inputDecoration(),
                          validator: _validatorNombre,
                        ),
                      ),
                    ],
                  ),
                ),

                // Horas trabajadas
                Padding(
                  padding: const EdgeInsets.only(bottom: 40),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        "Horas trabajadas",
                        style: TextStyle(fontSize: 20),
                      ),
                      const SizedBox(width: 35),
                      SizedBox(
                        width: 220,
                        child: TextFormField(
                          controller: horasController,
                          keyboardType: TextInputType.number,
                          decoration: _inputDecoration(),
                          validator: _validatorHoras,
                        ),
                      ),
                    ],
                  ),
                ),

                // Valor Hora
                Padding(
                  padding: const EdgeInsets.only(bottom: 50),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text("Valor Hora", style: TextStyle(fontSize: 20)),
                      const SizedBox(width: 90),
                      SizedBox(
                        width: 220,
                        child: TextFormField(
                          controller: valorhoraController,
                          keyboardType: TextInputType.number,
                          decoration: _inputDecoration(),
                          validator: _validatorValorHora,
                        ),
                      ),
                    ],
                  ),
                ),

                // Resultado Sueldo
                Padding(
                  padding: const EdgeInsets.only(bottom: 40),
                  child: Column(
                    children: [
                      Text(
                        "Empleado: $empleado",
                        style: const TextStyle(fontSize: 30),
                      ),
                      Text(
                        "Tu Sueldo es: \$${resultadosueldo.toStringAsFixed(2)}",
                        style: const TextStyle(fontSize: 30),
                      ),
                    ],
                  ),
                ),

                // Botón Calcular
                SizedBox(
                  width: 170,
                  child: ElevatedButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        final nombre = nombreController.text;
                        final horas = double.parse(horasController.text);
                        final valorhora = double.parse(
                          valorhoraController.text,
                        );
                        final calculosueldo = (horas * valorhora);
                        setState(() {
                          resultadosueldo = calculosueldo;
                          empleado = nombre;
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
