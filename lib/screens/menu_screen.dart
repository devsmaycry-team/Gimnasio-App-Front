import 'package:app_gym/screens/asistencias_screen.dart';
import 'package:app_gym/screens/membresia_screen.dart';
import 'package:app_gym/screens/rutina_screen.dart';
import 'package:app_gym/widgets/app_drawer.dart';
import 'package:flutter/material.dart';

class MenuScreen extends StatefulWidget {
  // Hacemos el rol obligatorio para evitar el TypeError: null
  final String role; 

  const MenuScreen({super.key, required this.role});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  // Datos simulados (En el futuro vendrán de tu DB/API)
  final String nombreUsuario = "Carlos";
  final int diasRestantes = 5;
  final bool cuotaVencida = false; 

  @override
  Widget build(BuildContext context) {
    // Verificación de seguridad para el rol
    final bool isTrainer = widget.role == 'ROLE_TRAINER';

    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        title: Text(isTrainer ? 'Panel Entrenador' : 'Gymbros Dashboard'),
        actions: [
          IconButton(
            onPressed: () {}, 
            icon: const Icon(Icons.notifications_none)
          ),
        ],
      ),
      // Pasamos el rol al drawer para que las opciones coincidan
      drawer: AppDrawer(role: widget.role),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. SALUDO
            Text(
              "¡Hola, $nombreUsuario! 👋",
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            Text(
              isTrainer 
                ? "Gestión de alumnos y clases para hoy." 
                : "Tu progreso y entrenamientos.",
              style: const TextStyle(color: Colors.grey),
            ),
            
            const SizedBox(height: 20),

            // 2. WIDGET DE ESTADO (Diferente según Rol)
            if (isTrainer) 
              _buildTrainerStatus() 
            else 
              _buildSocioStatus(context),

            const SizedBox(height: 25),

            // 3. ACCESOS RÁPIDOS
            const Text(
              "Gestión rápida", 
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)
            ),
            const SizedBox(height: 12),
            _buildQuickActions(isTrainer),

            const SizedBox(height: 25),

            // 4. RESUMEN O ESTADÍSTICAS
            isTrainer ? _buildTrainerStats() : _buildActivitySummary(),
          ],
        ),
      ),
    );
  }

  // --- WIDGETS PARA SOCIO ---
  Widget _buildSocioStatus(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: cuotaVencida ? Colors.red[50] : Colors.deepPurple[50],
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: cuotaVencida ? Colors.red : Colors.deepPurple.withOpacity(0.3)
        ),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Icon(
                cuotaVencida ? Icons.warning_amber_rounded : Icons.verified_user, 
                color: cuotaVencida ? Colors.red : Colors.deepPurple
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      cuotaVencida ? "CUOTA VENCIDA" : "MEMBRESÍA ACTIVA", 
                      style: TextStyle(
                        fontWeight: FontWeight.bold, 
                        color: cuotaVencida ? Colors.red : Colors.deepPurple
                      )
                    ),
                    Text(
                      cuotaVencida 
                        ? "Paga para recuperar el acceso." 
                        : "Tu cuota vence en $diasRestantes días.", 
                      style: const TextStyle(fontSize: 13)
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: cuotaVencida ? Colors.red : Colors.deepPurple, 
                foregroundColor: Colors.white
              ),
              onPressed: () => Navigator.push(
                context, 
                MaterialPageRoute(builder: (context) => const MembresiaScreen())
              ),
              child: Text(cuotaVencida ? "PAGAR AHORA" : "VER DETALLES"),
            ),
          )
        ],
      ),
    );
  }

  // --- WIDGETS PARA ENTRENADOR ---
  Widget _buildTrainerStatus() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [Colors.blue.shade700, Colors.blue.shade400]),
        borderRadius: BorderRadius.circular(20),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("MIS ALUMNOS", style: TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.bold)),
          Text("32", style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold)),
          SizedBox(height: 10),
          Row(
            children: [
              Icon(Icons.pending_actions, color: Colors.white, size: 16),
              SizedBox(width: 5),
              Text("5 rutinas por actualizar", style: TextStyle(color: Colors.white, fontSize: 13)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActions(bool isTrainer) {
    if (isTrainer) {
      return Row(
        children: [
          _buildQuickAction(context, Icons.groups, "Alumnos", Colors.blue, const Scaffold(body: Center(child: Text("Pantalla Alumnos")))),
          _buildQuickAction(context, Icons.video_library, "Ejercicios", Colors.orange, const Scaffold(body: Center(child: Text("Biblioteca")))),
          _buildQuickAction(context, Icons.checklist_rtl, "Asistencia", Colors.green, const Scaffold(body: Center(child: Text("Tomar Asistencia")))),
        ],
      );
    } else {
      return Row(
        children: [
          _buildQuickAction(context, Icons.fitness_center, "Rutina", Colors.blue, const RutinaScreen()),
          _buildQuickAction(context, Icons.qr_code_scanner, "Pase", Colors.orange, const MembresiaScreen()),
          _buildQuickAction(context, Icons.history, "Asistencias", Colors.green, const AsistenciasScreen()),
        ],
      );
    }
  }

  Widget _buildTrainerStats() {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20), 
        side: BorderSide(color: Colors.grey[200]!)
      ),
      child: const Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Próxima Clase", style: TextStyle(fontWeight: FontWeight.bold)), 
                Icon(Icons.timer_outlined, color: Colors.blue)
              ],
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text("Spinning Pro"),
              subtitle: Text("Hoy - 19:30 PM"),
              trailing: Icon(Icons.arrow_forward_ios, size: 14),
            )
          ],
        ),
      ),
    );
  }

  // --- MÉTODOS REUTILIZABLES ---
  Widget _buildQuickAction(BuildContext context, IconData icon, String label, Color color, Widget target) {
    return Expanded(
      child: GestureDetector(
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => target)),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(15), 
              decoration: BoxDecoration(color: color.withOpacity(0.1), shape: BoxShape.circle), 
              child: Icon(icon, color: color)
            ),
            const SizedBox(height: 8),
            Text(label, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500)),
          ],
        ),
      ),
    );
  }

  Widget _buildActivitySummary() {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20), 
        side: BorderSide(color: Colors.grey[200]!)
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween, 
              children: [
                Text("Tu Constancia", style: TextStyle(fontWeight: FontWeight.bold)), 
                Icon(Icons.auto_graph, color: Colors.grey)
              ]
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: ['L', 'M', 'M', 'J', 'V', 'S', 'D'].map((dia) {
                bool entreno = (dia == 'L' || dia == 'M' || dia == 'V');
                return Column(
                  children: [
                    Container(
                      height: 40, width: 8, 
                      decoration: BoxDecoration(
                        color: entreno ? Colors.deepPurple : Colors.grey[200], 
                        borderRadius: BorderRadius.circular(10)
                      )
                    ),
                    const SizedBox(height: 8),
                    Text(dia, style: const TextStyle(fontSize: 10, color: Colors.grey)),
                  ],
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}