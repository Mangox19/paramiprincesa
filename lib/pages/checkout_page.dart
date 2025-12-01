import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/order_provider.dart';

class CheckoutPage extends StatelessWidget {
  const CheckoutPage({super.key});

  @override
  Widget build(BuildContext context) {
    final order = Provider.of<OrderProvider>(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Checkout')),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            SwitchListTile(
              title: const Text('Entrega express'),
              value: order.express,
              onChanged: (v) => order.toggleExpress(v),
            ),
            ListTile(
              title: const Text('Programar pedido (evento)'),
              subtitle: Text(order.scheduledDate == null ? 'No programado' : order.scheduledDate.toString()),
              onTap: () async {
                final d = await showDatePicker(context: context, firstDate: DateTime.now(), lastDate: DateTime(2030), initialDate: DateTime.now());
                if (d != null) order.schedule(d);
              },
            ),
            TextField(
              decoration: const InputDecoration(labelText: 'Dirección de entrega'),
              onChanged: (v) => order.address = v,
            ),
            const Spacer(),
            ElevatedButton(
              onPressed: () async {
                // debes estar autenticado para tener uid real; aquí uso 'demo-uid' temporal
                final id = await order.placeOrder('demo-uid');
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Pedido $id creado')));
                Navigator.popUntil(context, ModalRoute.withName('/productos'));
              },
              child: const Text('Finalizar Pedido'),
            )
          ],
        ),
      ),
    );
  }
}
