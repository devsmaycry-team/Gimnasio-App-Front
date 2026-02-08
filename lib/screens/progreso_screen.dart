import 'package:app_gym/widgets/app_drawer.dart';
import 'package:flutter/material.dart';

class ProgresoScreen extends StatefulWidget {
  const ProgresoScreen({super.key});

  @override
  State<ProgresoScreen> createState() => _ProgresoScreenState();
}

class _ProgresoScreenState extends State<ProgresoScreen> {
  // --- DATOS SIMULADOS ---
  List<Map<String, String>> registros = [
    {'id': '1', 'fecha': '01 Feb', 'peso': '80.5'},
    {'id': '2', 'fecha': '15 Ene', 'peso': '81.8'},
    {'id': '3', 'fecha': '01 Ene', 'peso': '83.2'},
  ];

  @override
  Widget build(BuildContext context) {
    // 🛡️ PROTECCIÓN: Si no hay registros, definimos valores por defecto
    bool hayDatos = registros.isNotEmpty;
    double pesoActual = hayDatos ? double.parse(registros.first['peso']!) : 0.0;
    double pesoAnterior = hayDatos ? double.parse(registros.last['peso']!) : 0.0;

    final double diferenciaKg = pesoActual - pesoAnterior;
    final double porcentajeVar = pesoAnterior != 0 ? (diferenciaKg / pesoAnterior) * 100 : 0.0;
    final bool bajoDePeso = diferenciaKg < 0;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mi Progreso'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      drawer: const AppDrawer(role: 'ROLE_SOCIO'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Solo mostramos la tarjeta y tendencia si hay datos
            if (hayDatos) ...[
              _buildPesoCard(pesoActual, bajoDePeso, diferenciaKg, porcentajeVar),
              const SizedBox(height: 20),
              _buildMensajeTendencia(bajoDePeso, porcentajeVar),
            ] else 
              _buildEmptyState(), // Mensaje cuando no hay nada

            const SizedBox(height: 35),

            const Text(
              "Historial de peso",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            
            if (hayDatos) 
              _buildHistorialList(context)
            else 
              const Center(child: Text("No hay registros guardados", style: TextStyle(color: Colors.grey))),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddPesoDialog(context),
        label: const Text("Registrar Peso"),
        icon: const Icon(Icons.add),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
    );
  }

  // --- WIDGET PARA CUANDO LA LISTA ESTÁ VACÍA ---
  Widget _buildEmptyState() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(40),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(20),
      ),
      child: const Column(
        children: [
          Icon(Icons.monitor_weight_outlined, size: 60, color: Colors.grey),
          SizedBox(height: 10),
          Text("Aún no tienes mediciones", style: TextStyle(fontWeight: FontWeight.bold)),
          Text("Pulsa el botón + para empezar", style: TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }

  // --- WIDGET: TARJETA DE PESO ---
  Widget _buildPesoCard(double peso, bool bajo, double diff, double porc) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 15)],
      ),
      child: Column(
        children: [
          const Text("PESO ACTUAL", style: TextStyle(color: Colors.grey, letterSpacing: 1.2, fontSize: 12)),
          const SizedBox(height: 8),
          Text("$peso kg", style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          if (registros.length > 1) // Solo mostrar tendencia si hay al menos 2 pesos
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(bajo ? Icons.trending_down : Icons.trending_up, color: bajo ? Colors.green : Colors.red, size: 24),
                const SizedBox(width: 8),
                Text(
                  "${diff.abs().toStringAsFixed(1)} kg (${porc.abs().toStringAsFixed(1)}%)",
                  style: TextStyle(color: bajo ? Colors.green : Colors.red, fontWeight: FontWeight.bold, fontSize: 18),
                ),
              ],
            ),
        ],
      ),
    );
  }

  // --- WIDGET: MENSAJE DE TENDENCIA ---
  Widget _buildMensajeTendencia(bool bajo, double porc) {
    if (registros.length < 2) return const SizedBox.shrink(); // No mostrar si es el primer peso
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: bajo ? Colors.green.withOpacity(0.1) : Colors.orange.withOpacity(0.1),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: bajo ? Colors.green.withOpacity(0.3) : Colors.orange.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          Icon(bajo ? Icons.check_circle_outline : Icons.info_outline, color: bajo ? Colors.green : Colors.orange),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              bajo
                  ? "¡Bien! Bajaste un ${porc.abs().toStringAsFixed(1)}% de tu peso."
                  : "Tu peso subió un ${porc.abs().toStringAsFixed(1)}%. ¡Mantente enfocado!",
              style: TextStyle(color: bajo ? Colors.green.shade800 : Colors.orange.shade800, fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ),
    );
  }

  // --- WIDGET: LISTA DE HISTORIAL ---
  Widget _buildHistorialList(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: registros.length,
      separatorBuilder: (context, index) => const Divider(),
      itemBuilder: (context, index) {
        final r = registros[index];
        return ListTile(
          contentPadding: EdgeInsets.zero,
          leading: const CircleAvatar(
            backgroundColor: Color(0xFFF3E5F5),
            child: Icon(Icons.history, color: Colors.deepPurple, size: 20),
          ),
          title: Text(r['fecha']!, style: const TextStyle(fontWeight: FontWeight.w600)),
          subtitle: Text("${r['peso']} kg"),
          trailing: IconButton(
            icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
            onPressed: () => _confirmarBorrado(context, index),
          ),
        );
      },
    );
  }

  void _confirmarBorrado(BuildContext context, int index) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("¿Eliminar?"),
        content: const Text("Esta acción no se puede deshacer."),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancelar")),
          TextButton(
            onPressed: () {
              setState(() {
                registros.removeAt(index);
              });
              Navigator.pop(context);
            },
            child: const Text("Eliminar", style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  void _showAddPesoDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text("Nuevo Registro"),
        content: const TextField(
          autofocus: true,
          keyboardType: TextInputType.numberWithOptions(decimal: true),
          decoration: InputDecoration(labelText: "Peso en kg", suffixText: "kg", border: OutlineInputBorder()),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancelar")),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.deepPurple, foregroundColor: Colors.white),
            onPressed: () => Navigator.pop(context),
            child: const Text("Guardar"),
          ),
        ],
      ),
    );
  }
}