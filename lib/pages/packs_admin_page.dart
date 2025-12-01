import 'package:flutter/material.dart';

class PacksAdminPage extends StatefulWidget {
  const PacksAdminPage({super.key});

  @override
  State<PacksAdminPage> createState() => _PacksAdminPageState();
}

class _PacksAdminPageState extends State<PacksAdminPage> {
  List<Map<String, dynamic>> packs = [
    {"nombre": "Pack Fiesta 6 unidades", "precio": 42.90},
    {"nombre": "Pack Evento 12 unidades", "precio": 79.50},
  ];

  final nombreCtrl = TextEditingController();
  final precioCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F8FA),

      appBar: AppBar(
        title: const Text(
          "Administrar Packs",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.black,
      ),

      floatingActionButton: FloatingActionButton.extended(
        onPressed: _mostrarModalCrearPack,
        backgroundColor: const Color(0xFF7A4DFF),
        icon: const Icon(Icons.add),
        label: const Text("Nuevo Pack"),
      ),

      body: ListView.builder(
        padding: const EdgeInsets.all(18),
        itemCount: packs.length,
        itemBuilder: (_, i) {
          final pack = packs[i];
          return _packCard(
            nombre: pack["nombre"],
            precio: pack["precio"],
            onEdit: () => _mostrarModalEditarPack(i),
            onDelete: () => setState(() => packs.removeAt(i)),
          );
        },
      ),
    );
  }

  Widget _packCard({required String nombre, required double precio, required VoidCallback onEdit, required VoidCallback onDelete}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black12.withOpacity(0.08),
            blurRadius: 10,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: Row(
        children: [
          const Icon(Icons.inventory_2_rounded, size: 38, color: Color(0xFF7A4DFF)),
          const SizedBox(width: 14),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(nombre, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                Text("S/ $precio",
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: Color(0xFF7A4DFF))),
              ],
            ),
          ),

          Row(
            children: [
              IconButton(onPressed: onEdit, icon: const Icon(Icons.edit, color: Colors.orange)),
              IconButton(onPressed: onDelete, icon: const Icon(Icons.delete, color: Colors.red)),
            ],
          )
        ],
      ),
    );
  }

  void _mostrarModalCrearPack() {
    nombreCtrl.clear();
    precioCtrl.clear();
    _mostrarModal(
      titulo: "Nuevo Pack",
      onSave: () {
        setState(() {
          packs.add({
            "nombre": nombreCtrl.text,
            "precio": double.tryParse(precioCtrl.text) ?? 0,
          });
        });
        Navigator.pop(context);
      },
    );
  }

  void _mostrarModalEditarPack(int index) {
    nombreCtrl.text = packs[index]["nombre"];
    precioCtrl.text = packs[index]["precio"].toString();
    _mostrarModal(
      titulo: "Editar Pack",
      onSave: () {
        setState(() {
          packs[index] = {
            "nombre": nombreCtrl.text,
            "precio": double.tryParse(precioCtrl.text) ?? 0,
          };
        });
        Navigator.pop(context);
      },
    );
  }

  void _mostrarModal({required String titulo, required VoidCallback onSave}) {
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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(titulo,
                style: const TextStyle(
                    fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),

            TextField(
              controller: nombreCtrl,
              decoration: InputDecoration(
                labelText: "Nombre del Pack",
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14)),
              ),
            ),
            const SizedBox(height: 14),

            TextField(
              controller: precioCtrl,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Precio",
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14)),
              ),
            ),

            const SizedBox(height: 26),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: onSave,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF7A4DFF),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16)),
                ),
                child: const Text("Guardar",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ),
            ),
            const SizedBox(height: 18),
          ],
        ),
      ),
    );
  }
}
