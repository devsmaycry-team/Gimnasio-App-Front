import 'package:app_gym/screens/asistencias_screen.dart'; // Importa la nueva pantalla
import 'package:app_gym/widgets/app_drawer.dart';
import 'package:flutter/material.dart';

class MembresiaScreen extends StatelessWidget {
  const MembresiaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Datos simulados (Tablas Socio y Membresia)
    const String nombreSocio = "Fulano de Tal";
    const String tipoPlan = "Plan Musculación + Crossfit";
    const String fechaVencimiento = "15/03/2026";
    const bool estaActivo = true;
    const String socioId = "ID-88293"; // Este es el dato que leerá el Admin

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mi Membresía'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      drawer: const AppDrawer(role: 'ROLE_SOCIO'),
      backgroundColor: Colors.grey[100],
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            // 1. CARNET DIGITAL
            _buildDigitalCard(nombreSocio, tipoPlan, fechaVencimiento, estaActivo),
            
            const SizedBox(height: 25),
            
            // 2. QR PARA ESCANEO DEL ADMINISTRADOR
            _buildAccessQR(socioId),
            
            const SizedBox(height: 25),
            
            // 3. DETALLES Y ACCESO A HISTORIAL
            _buildDetailsAndActions(context),
          ],
        ),
      ),
    );
  }

  Widget _buildDigitalCard(String nombre, String plan, String vencimiento, bool activo) {
    return Container(
      width: double.infinity,
      height: 220,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: activo 
            ? [Colors.deepPurple.shade700, Colors.deepPurple.shade400]
            : [Colors.grey.shade700, Colors.grey.shade500],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: Colors.deepPurple.withOpacity(0.3), blurRadius: 15, offset: const Offset(0, 8))
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            right: -20,
            top: -20,
            child: Icon(Icons.fitness_center, size: 150, color: Colors.white.withOpacity(0.1)),
          ),
          Padding(
            padding: const EdgeInsets.all(25.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text("GYM APP", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, letterSpacing: 2)),
                    Icon(activo ? Icons.verified : Icons.error, color: Colors.white),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(nombre, style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                    Text(plan, style: TextStyle(color: Colors.white.withOpacity(0.8), fontSize: 14)),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text("VENCE EL:", style: TextStyle(color: Colors.white70, fontSize: 10)),
                    Text(vencimiento, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  ],
                )
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAccessQR(String id) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.deepPurple.withOpacity(0.1)),
      ),
      child: Column(
        children: [
          const Text(
            "PASE DE ACCESO",
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.deepPurple, letterSpacing: 1.2),
          ),
          const SizedBox(height: 20),
          // Simulamos el QR. En producción usarías la librería qr_flutter
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade200),
              borderRadius: BorderRadius.circular(15),
            ),
            child: const Icon(Icons.qr_code_scanner, size: 180, color: Colors.black87),
          ),
          const SizedBox(height: 15),
          Text(
            id,
            style: const TextStyle(color: Colors.grey, fontWeight: FontWeight.w500, letterSpacing: 3),
          ),
          const SizedBox(height: 10),
          const Text(
            "Muestra este código al recepcionista para registrar tu entrada.",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12, color: Colors.grey),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailsAndActions(BuildContext context) {
    return Column(
      children: [
        _detailTile(Icons.timer_outlined, "Días restantes de plan", "22 días"),
        _detailTile(Icons.info_outline, "Estado de pago", "Al día"),
        const Divider(),
        ListTile(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const AsistenciasScreen()),
            );
          },
          leading: const Icon(Icons.history, color: Colors.deepPurple),
          title: const Text("Ver historial de asistencias"),
          trailing: const Icon(Icons.chevron_right),
        ),
      ],
    );
  }

  Widget _detailTile(IconData icon, String label, String value) {
    return ListTile(
      leading: Icon(icon, color: Colors.deepPurple),
      title: Text(label, style: const TextStyle(fontSize: 14)),
      trailing: Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
    );
  }
}