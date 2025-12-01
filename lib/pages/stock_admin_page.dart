import 'package:flutter/material.dart';

class StockAdminPage extends StatefulWidget {
  const StockAdminPage({super.key});

  @override
  State<StockAdminPage> createState() => _StockAdminPageState();
}

class _StockAdminPageState extends State<StockAdminPage> {
  List<Map<String, dynamic>> stock = [
    {
      "producto": "Bebida Fresa 500ml",
      "cantidad": 24,
      "caducidad": DateTime.now().add(const Duration(days: 25)),
    },
    {
      "producto": "Blue Punch 350ml",
      "cantidad": 8,
      "caducidad": DateTime.now().add(const Duration(days: 8)),
    },
    {
      "producto": "Piña Colada 1L",
      "cantidad": 2,
      "caducidad": DateTime.now().add(const Duration(days: 2)),
    },
  ];

  final productoCtrl = TextEditingController();
  final cantidadCtrl = TextEditingController();
  DateTime? caducidadFecha;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F8FA),

      appBar: AppBar(
        title: const Text(
          "Control de Inventario",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.black,
      ),

      floatingActionButton: FloatingActionButton.extended(
        onPressed: _modalNuevoLote,
        icon: const Icon(Icons.add),
        label: const Text("Nuevo Lote"),
        backgroundColor: const Color(0xFF7A4DFF),
      ),

      body: ListView.builder(
        padding: const EdgeInsets.all(18),
        itemCount: stock.length,
        itemBuilder: (_, i) => _stockCard(i),
      ),
    );
  }

  Widget _stockCard(int index) {
    final item = stock[index];
    final daysLeft = item["caducidad"].difference(DateTime.now()).inDays;

    Color color;
    if (daysLeft <= 3) {
      color = Colors.redAccent;
    } else if (daysLeft <= 10) {
      color = Colors.orangeAccent;
    } else {
      color = Colors.green;
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            blurRadius: 10,
            color: Colors.black12.withOpacity(0.08),
            offset: const Offset(0, 4),
          )
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// TÍTULO + ÍCONO
          Row(
            children: [
              Icon(Icons.inventory_rounded, size: 36, color: color),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  item["producto"],
                  style: const TextStyle(
                    fontSize: 20, fontWeight: FontWeight.w700),
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Cantidad: ${item["cantidad"]}",
                  style: const TextStyle(
                      fontSize: 18, fontWeight: FontWeight.bold)),
              Row(
                children: [
                  IconButton(
                    onPressed: () {
                      setState(() => item["cantidad"]++);
                    },
                    icon: const Icon(Icons.add_circle, color: Color(0xFF7A4DFF), size: 28),
                  ),
                  IconButton(
                    onPressed: () {
                      if (item["cantidad"] > 0) {
                        setState(() => item["cantidad"]--);
                      }
                    },
                    icon: const Icon(Icons.remove_circle, color: Colors.redAccent, size: 28),
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(height: 10),
          Text(
            "Caduca en $daysLeft días",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: color),
          ),

          const SizedBox(height: 10),

          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: () {},
              child: const Text(
                "Ver historial →",
                style:
                    TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF7A4DFF)),
              ),
            ),
          )
        ],
      ),
    );
  }

  void _modalNuevoLote() {
    productoCtrl.clear();
    cantidadCtrl.clear();
    caducidadFecha = null;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(26)),
      ),
      builder: (_) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
          left: 22, right: 22, top: 30),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text("Nuevo lote",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),

            const SizedBox(height: 18),
            TextField(
              controller: productoCtrl,
              decoration: InputDecoration(
                labelText: "Producto",
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14)),
              ),
            ),
            const SizedBox(height: 16),

            TextField(
              controller: cantidadCtrl,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Cantidad",
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14)),
              ),
            ),
            const SizedBox(height: 16),

            ElevatedButton(
              onPressed: () async {
                final fecha = await showDatePicker(
                  context: context,
                  initialDate: DateTime.now(),
                  firstDate: DateTime.now(),
                  lastDate: DateTime(2035),
                );
                setState(() => caducidadFecha = fecha);
              },
              style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF7A4DFF)),
              child: Text(caducidadFecha == null
                  ? "Elegir fecha caducidad"
                  : caducidadFecha.toString().substring(0, 10)),
            ),

            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  setState(() {
                    stock.add({
                      "producto": productoCtrl.text,
                      "cantidad": int.tryParse(cantidadCtrl.text) ?? 0,
                      "caducidad": caducidadFecha ?? DateTime.now(),
                    });
                  });
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF7A4DFF),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16)),
                ),
                child: const Text("Guardar",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
