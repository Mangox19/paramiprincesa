import 'package:flutter/material.dart';

class ProgramarPedidoPage extends StatefulWidget {
  const ProgramarPedidoPage({super.key});

  @override
  State<ProgramarPedidoPage> createState() => _ProgramarPedidoPageState();
}

class _ProgramarPedidoPageState extends State<ProgramarPedidoPage> {
  DateTime? fechaEntrega;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Programar Entrega"),
        foregroundColor: Colors.black,
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: () async {
            DateTime? picked = await showDatePicker(
              context: context,
              initialDate: DateTime.now(),
              firstDate: DateTime.now(),
              lastDate: DateTime(2030),
            );

            if (picked != null) {
              setState(() {
                fechaEntrega = picked;
              });

              Navigator.pop(context, picked); // 👈 Regresa la fecha real
            }
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF7A4DFF),
            padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
          ),
          child: const Text(
            "Seleccionar fecha",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}
