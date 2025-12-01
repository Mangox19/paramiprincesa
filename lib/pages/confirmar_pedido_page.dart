import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';

class ConfirmarPedidoPage extends StatefulWidget {
  const ConfirmarPedidoPage({super.key});

  @override
  State<ConfirmarPedidoPage> createState() => _ConfirmarPedidoPageState();
}

class _ConfirmarPedidoPageState extends State<ConfirmarPedidoPage> {
  DateTime? fechaEntrega;

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);

    return Scaffold(
      backgroundColor: const Color(0xFFF8F8FA),
      appBar: AppBar(
        title: const Text("Confirmar Pedido",
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
        backgroundColor: Colors.transparent,
        centerTitle: true,
        elevation: 0,
        foregroundColor: Colors.black,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Resumen del pedido",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),

            Text(
              "Fecha entrega: ${fechaEntrega != null ? "${fechaEntrega!.day}/${fechaEntrega!.month}/${fechaEntrega!.year}" : "No asignada"}",
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 12),

            Text(
              "Total: S/ ${cart.total.toStringAsFixed(2)}",
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const Spacer(),

            ElevatedButton(
              onPressed: () async {
                if (fechaEntrega == null) {
                  final fecha = await Navigator.pushNamed(context, "/programar");

                  if (fecha != null) {
                    setState(() {
                      fechaEntrega = fecha as DateTime;
                    });

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("📅 Fecha programada correctamente"),
                      ),
                    );
                  }

                  return;
                }

                // Si ya hay fecha -> confirmar pedido
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      "🎉 Pedido confirmado para el ${fechaEntrega!.day}/${fechaEntrega!.month}/${fechaEntrega!.year}",
                    ),
                  ),
                );

                cart.clear(); // 🧹 Vaciar carrito

                // Redirigir a catálogo
                Navigator.pushNamedAndRemoveUntil(
                    context, "/home", (route) => false); 
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF7A4DFF),
                padding: const EdgeInsets.symmetric(vertical: 18),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18)),
              ),
              child: Text(
                fechaEntrega == null
                    ? "Programar o Confirmar Entrega"
                    : "Confirmar Pedido",
                style: const TextStyle(
                    fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
