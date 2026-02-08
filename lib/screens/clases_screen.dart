import 'package:app_gym/widgets/app_drawer.dart';
import 'package:flutter/material.dart';

class ClasesScreen extends StatelessWidget {
  const ClasesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2, // Dos pestañas: Todas las clases y Mis Inscripciones
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Clases y Grupos'),
          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white,
          bottom: const TabBar(
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white70,
            indicatorColor: Colors.white,
            tabs: [
              Tab(text: 'Disponibles', icon: Icon(Icons.calendar_month)),
              Tab(text: 'Mis Clases', icon: Icon(Icons.how_to_reg)),
            ],
          ),
        ),
        drawer: const AppDrawer(role: 'ROLE_SOCIO'),
        body: TabBarView(
          children: [
            _buildDisponiblesTab(context),
            _buildMisClasesTab(),
          ],
        ),
      ),
    );
  }

  // --- TAB 1: CLASES DISPONIBLES (Consulta a tabla Clase + horarios_clases) ---
  Widget _buildDisponiblesTab(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _sectionTitle("Hoy - Lunes"),
        _claseCard(context, "Crossfit", "09:00 - 10:00", "Coach: Lucas", 12, 20, true),
        _claseCard(context, "Yoga", "10:30 - 11:30", "Coach: Ana", 5, 15, true),
        const SizedBox(height: 10),
        _sectionTitle("Mañana - Martes"),
        _claseCard(context, "Funcional", "08:00 - 09:00", "Coach: Marcos", 18, 18, false), // Cupo lleno
      ],
    );
  }

  // --- TAB 2: MIS INSCRIPCIONES (Consulta a tabla InscripcionClases) ---
  Widget _buildMisClasesTab() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.event_available, size: 80, color: Colors.grey),
          const SizedBox(height: 16),
          const Text("Aún no te has inscrito a ninguna clase", 
            style: TextStyle(color: Colors.grey, fontSize: 16)),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {}, // Cambiar a la pestaña 0
            child: const Text("Explorar clases"),
          )
        ],
      ),
    );
  }

  // --- WIDGET PARA CADA CLASE ---
  Widget _claseCard(BuildContext context, String nombre, String hora, String coach, int inscritos, int total, bool disponible) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        title: Text(nombre, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("$hora • $coach"),
            const SizedBox(height: 4),
            Text("Cupos: $inscritos / $total", 
              style: TextStyle(color: (inscritos >= total) ? Colors.red : Colors.green)),
          ],
        ),
        trailing: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: disponible ? Colors.deepPurple : Colors.grey,
            foregroundColor: Colors.white,
          ),
          onPressed: disponible ? () => _confirmarInscripcion(context, nombre, hora) : null,
          child: Text(disponible ? "Unirme" : "Lleno"),
        ),
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.deepPurple)),
    );
  }

  void _confirmarInscripcion(BuildContext context, String clase, String hora) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Confirmar inscripción"),
        content: Text("¿Deseas anotarte en $clase a las $hora?"),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancelar")),
          ElevatedButton(
            onPressed: () {
              // Aquí insertarías en la tabla InscripcionClases
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("¡Inscrito en $clase con éxito!")),
              );
            }, 
            child: const Text("Confirmar")
          ),
        ],
      ),
    );
  }
}