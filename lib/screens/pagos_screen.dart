import 'package:app_gym/widgets/app_drawer.dart';
import 'package:flutter/material.dart';

class PagosScreen extends StatelessWidget {
  const PagosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mi Contabilidad'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      drawer: const AppDrawer(role: 'ROLE_SOCIO'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- RESUMEN DE MEMBRESÍA ACTUAL ---
            _buildStatusMembresia(),
            
            const SizedBox(height: 25),
            
            const Text(
              "Historial de Pagos",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            
            // --- LISTA DE PAGOS ---
            _buildListaPagos(),
          ],
        ),
      ),
    );
  }

  // --- 1. TARJETA DE ESTADO (Tabla Membresia) ---
  Widget _buildStatusMembresia() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.deepPurple.shade50,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.deepPurple.shade100),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text("Plan Actual:", style: TextStyle(fontWeight: FontWeight.bold)),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.green,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Text("ACTIVO", style: TextStyle(color: Colors.white, fontSize: 10)),
              ),
            ],
          ),
          const SizedBox(height: 5),
          const Align(
            alignment: Alignment.centerLeft,
            child: Text("Socio VIP - Mensual", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.deepPurple)),
          ),
          const Divider(),
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Vence el:", style: TextStyle(color: Colors.grey)),
              Text("15 de Marzo, 2026", style: TextStyle(fontWeight: FontWeight.w600)),
            ],
          ),
        ],
      ),
    );
  }

  // --- 2. LISTA DE PAGOS (Tabla Pago) ---
  Widget _buildListaPagos() {
    // Datos simulados del DER
    final pagos = [
      {'monto': '45.00', 'fecha': '15 Feb 2026', 'metodo': 'Tarjeta', 'estado': 'Completado'},
      {'monto': '45.00', 'fecha': '15 Ene 2026', 'metodo': 'Efectivo', 'estado': 'Completado'},
      {'monto': '40.00', 'fecha': '15 Dic 2025', 'metodo': 'Transferencia', 'estado': 'Completado'},
    ];

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: pagos.length,
      itemBuilder: (context, index) {
        final p = pagos[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          child: ListTile(
            leading: const CircleAvatar(
              backgroundColor: Colors.greenAccent,
              child: Icon(Icons.attach_money, color: Colors.green),
            ),
            title: Text("\$${p['monto']}", style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text("${p['fecha']} • ${p['metodo']}"),
            trailing: const Icon(Icons.download_rounded, color: Colors.grey), // Simula descargar recibo
            onTap: () {
              // Ver detalle del pago
            },
          ),
        );
      },
    );
  }
}