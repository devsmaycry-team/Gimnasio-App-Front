import 'package:app_gym/widgets/app_drawer.dart';
import 'package:flutter/material.dart';

class AsistenciasScreen extends StatefulWidget {
  const AsistenciasScreen({super.key});

  @override
  State<AsistenciasScreen> createState() => _AsistenciasScreenState();
}

class _AsistenciasScreenState extends State<AsistenciasScreen> {
  // --- FILTRO DE ESTADO ---
  String mesSeleccionado = "Febrero 2026";

  // --- DATOS SIMULADOS (Tabla Asistencia) ---
  final List<Map<String, String>> todasLasAsistencias = [
    {'fecha': '08/02/2026', 'dia': 'Domingo', 'hora': '09:15', 'mes': 'Febrero 2026'},
    {'fecha': '06/02/2026', 'dia': 'Viernes', 'hora': '18:30', 'mes': 'Febrero 2026'},
    {'fecha': '04/02/2026', 'dia': 'Miércoles', 'hora': '08:00', 'mes': 'Febrero 2026'},
    {'fecha': '30/01/2026', 'dia': 'Viernes', 'hora': '19:00', 'mes': 'Enero 2026'},
    {'fecha': '28/01/2026', 'dia': 'Miércoles', 'hora': '07:30', 'mes': 'Enero 2026'},
  ];

  @override
  Widget build(BuildContext context) {
    // Filtrado lógico según el mes seleccionado
    final asistenciasFiltradas = todasLasAsistencias
        .where((a) => a['mes'] == mesSeleccionado)
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mis Asistencias'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      drawer: const AppDrawer(role: 'ROLE_SOCIO'),
      body: Column(
        children: [
          // 1. SELECTOR DE MES (FILTRO)
          _buildFiltroMes(),

          // 2. RESUMEN RÁPIDO DEL MES
          _buildResumenMes(asistenciasFiltradas.length),

          // 3. LISTADO DETALLADO
          Expanded(
            child: asistenciasFiltradas.isEmpty
                ? _buildEmptyState()
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: asistenciasFiltradas.length,
                    itemBuilder: (context, index) {
                      final asist = asistenciasFiltradas[index];
                      return _buildAsistenciaCard(asist);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  // --- WIDGET: SELECTOR DE MES ---
  Widget _buildFiltroMes() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      color: Colors.white,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text("Filtrar por mes:", style: TextStyle(fontWeight: FontWeight.bold)),
          DropdownButton<String>(
            value: mesSeleccionado,
            underline: const SizedBox(),
            items: <String>['Enero 2026', 'Febrero 2026', 'Marzo 2026']
                .map((String value) {
              return DropdownMenuItem<String>(
                value: value,
                child: Text(value),
              );
            }).toList(),
            onChanged: (val) {
              setState(() => mesSeleccionado = val!);
            },
          ),
        ],
      ),
    );
  }

  // --- WIDGET: RESUMEN DEL MES ---
  Widget _buildResumenMes(int total) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.deepPurple,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _resumenItem("Total Visitas", total.toString()),
          Container(width: 1, height: 40, color: Colors.white24),
          _resumenItem("Frecuencia", "${(total / 4).toStringAsFixed(1)}/sem"),
        ],
      ),
    );
  }

  Widget _resumenItem(String label, String value) {
    return Column(
      children: [
        Text(value, style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
        Text(label, style: const TextStyle(color: Colors.white70, fontSize: 12)),
      ],
    );
  }

  // --- WIDGET: CARD DE ASISTENCIA ---
  Widget _buildAsistenciaCard(Map<String, String> asist) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.deepPurple.shade50,
            borderRadius: BorderRadius.circular(10),
          ),
          child: const Icon(Icons.calendar_today, color: Colors.deepPurple, size: 20),
        ),
        title: Text(asist['dia']!, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(asist['fecha']!),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(asist['hora']!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const Text("Ingreso", style: TextStyle(fontSize: 10, color: Colors.grey)),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.event_busy, size: 60, color: Colors.grey),
          SizedBox(height: 10),
          Text("No hay asistencias registradas en este mes", style: TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }
}