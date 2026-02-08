import 'package:flutter/material.dart';

class MisAlumnosScreen extends StatelessWidget {
  const MisAlumnosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white,
          title: const Text("Gestión de Alumnos"),
          bottom: const TabBar(
            indicatorColor: Colors.white,
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white70,
            tabs: [
              Tab(text: "Clases Grupales", icon: Icon(Icons.groups)),
              Tab(text: "Por Rutina", icon: Icon(Icons.fitness_center)),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildClasesTab(), // Alumnos de InscripcionClases
            _buildRutinasTab(), // Alumnos con Rutina asignada
          ],
        ),
      ),
    );
  }

  // LISTADO BASADO EN TABLA: InscripcionClases -> Clase
  Widget _buildClasesTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _claseHeader("Crossfit - 08:00 AM", "12 alumnos"),
        _alumnoTile("Juan Perez", "Asistencia: 80%"),
        _alumnoTile("Maria Garcia", "Asistencia: 100%"),
        const SizedBox(height: 20),
        _claseHeader("Yoga - 10:00 AM", "5 alumnos"),
        _alumnoTile("Ricardo Fort", "Asistencia: 20%"),
      ],
    );
  }

  // LISTADO BASADO EN TABLA: Rutina -> Socio
  Widget _buildRutinasTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(vertical: 10),
          child: Text("Socios con rutinas bajo mi supervisión", 
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey)),
        ),
        _alumnoTile("Ana Clara", "Rutina: Definición - Sem 2"),
        _alumnoTile("Pedro Gomez", "Rutina: Fuerza - Sem 4"),
      ],
    );
  }

  Widget _claseHeader(String nombre, String cant) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      decoration: BoxDecoration(color: Colors.grey[200], borderRadius: BorderRadius.circular(8)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(nombre, style: const TextStyle(fontWeight: FontWeight.bold)),
          Text(cant, style: const TextStyle(fontSize: 12, color: Colors.deepPurple)),
        ],
      ),
    );
  }

  Widget _alumnoTile(String nombre, String sub) {
    return ListTile(
      leading: const CircleAvatar(child: Icon(Icons.person)),
      title: Text(nombre),
      subtitle: Text(sub),
      trailing: const Icon(Icons.arrow_forward_ios, size: 14),
      onTap: () {},
    );
  }
}