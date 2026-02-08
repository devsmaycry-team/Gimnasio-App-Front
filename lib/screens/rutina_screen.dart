import 'package:app_gym/screens/ejercicio_detalle_screen.dart';
import 'package:app_gym/widgets/app_drawer.dart';
import 'package:flutter/material.dart';

class RutinaScreen extends StatelessWidget {
  const RutinaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mi Rutina de Hoy'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      drawer: const AppDrawer(role: 'ROLE_SOCIO'),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          _buildHeader(),
          const SizedBox(height: 20),
          // Pasamos 'context' como primer argumento
          _buildEjercicioCard(context, 'Press de Banca', '4 series x 10 reps', 'Pecho', true),
          _buildEjercicioCard(context, 'Aperturas con Mancuernas', '3 series x 12 reps', 'Pecho', false),
          _buildEjercicioCard(context, 'Flexiones de Brazo', 'Hasta el fallo', 'Pecho/Tríceps', false),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.deepPurple.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Rutina: Hipertrofia A', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          Text('Enfoque: Empuje (Pecho/Hombro/Tríceps)', style: TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }

  Widget _buildEjercicioCard(BuildContext context, String nombre, String detalle, String musculo, bool completado) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: completado ? Colors.green : Colors.deepPurple,
          child: Icon(
            completado ? Icons.check : Icons.fitness_center,
            color: Colors.white,
          ),
        ),
        title: Text(nombre, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text('$musculo • $detalle'),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => EjercicioDetalleScreen(
                nombre: nombre,
                musculo: musculo,
              ),
            ),
          );
        },
      ),
    );
  }
}