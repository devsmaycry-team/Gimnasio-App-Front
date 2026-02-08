
import 'package:app_gym/screens/asignar_rutina_screen.dart';
import 'package:app_gym/screens/asistencias_screen.dart';
import 'package:app_gym/screens/biblioteca_ejercicios_screen.dart';
import 'package:app_gym/screens/clases_screen.dart';
import 'package:app_gym/screens/membresia_screen.dart';
import 'package:app_gym/screens/menu_screen.dart';
import 'package:app_gym/screens/mis_alumnos_screen.dart';
import 'package:app_gym/screens/mis_clases_grupales_screen.dart';
import 'package:app_gym/screens/pagos_screen.dart';
import 'package:app_gym/screens/pasar_asistencia_screen.dart';
import 'package:app_gym/screens/progreso_screen.dart';
import 'package:app_gym/screens/rutina_screen.dart';
import 'package:flutter/material.dart';

class AppDrawer extends StatelessWidget {
  final String? role;

  const AppDrawer({
    super.key,
    this.role,
  });

  bool get isLoggedIn => role != null;

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          // HEADER PROFESIONAL
          UserAccountsDrawerHeader(
            decoration: const BoxDecoration(color: Colors.deepPurple),
            currentAccountPicture: const CircleAvatar(
              backgroundColor: Colors.white,
              child: Icon(Icons.person, color: Colors.deepPurple, size: 40),
            ),
            accountName: Text(
              isLoggedIn ? 'Fulano de Tal' : 'Bienvenido',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            accountEmail: Text(isLoggedIn ? _roleLabel() : 'Invitado'),
          ),

          // ❌ NO LOGUEADO
          if (!isLoggedIn) ...[
            _drawerTile(Icons.login, 'Ingresar', () {
              // Lógica de Login
            }),
            _drawerTile(Icons.person_add, 'Registrarse', () {
              // Lógica de Registro
            }),
          ],

          // ✅ LOGUEADO - COMÚN PARA TODOS
          if (isLoggedIn) ...[
            _drawerTile(Icons.dashboard_outlined, 'Inicio', () {
              Navigator.pop(context); // Cierra el Drawer
              // Limpia el historial y va al Inicio para no acumular pantallas
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => const MenuScreen(role: 'ROLE_TRAINER')),
                (route) => false,
              );
            }),
            const Divider(),

            // 👤 SECCIÓN SOCIO
            if (role == 'ROLE_SOCIO') ...[
              _sectionTitle('MI ENTRENAMIENTO'),
              _drawerTile(Icons.fitness_center, 'Mi Rutina de Hoy', () {
                _navigate(context, const RutinaScreen());
              }),
              _drawerTile(Icons.calendar_month, 'Clases y Grupos', () {
                _navigate(context, const ClasesScreen());
              }),
              _drawerTile(Icons.query_stats, 'Mi Progreso Físico', () {
                _navigate(context, const ProgresoScreen());
              }),
              _drawerTile(Icons.history, 'Mis Asistencias', () {
                _navigate(context, const AsistenciasScreen());
              }),
              const Divider(),
              _sectionTitle('ADMINISTRACIÓN'),
              _drawerTile(Icons.credit_card, 'Historial de Pagos', () {
                _navigate(context, const PagosScreen());
              }),
              _drawerTile(Icons.badge, 'Membresía Activa', () {
                _navigate(context, const MembresiaScreen());
              }),
            ],

            // 🧑‍🏫 SECCIÓN TRAINER
            if (role == 'ROLE_TRAINER') ...[
              _sectionTitle('GESTIÓN DEPORTIVA'),
              _drawerTile(Icons.groups, 'Mis Alumnos', () {
                _navigate(context, const MisAlumnosScreen());
              }),
              _drawerTile(Icons.description_outlined, 'Asignar Rutinas', () {
                _navigate(context, const AsignarRutinaScreen());
              }),
              _drawerTile(Icons.video_library, 'Biblioteca de Ejercicios', () {
                _navigate(context, const BibliotecaEjerciciosScreen());
              }),
              const Divider(),
              _sectionTitle('AGENDA'),
              _drawerTile(Icons.edit_calendar, 'Mis Clases Grupales', () {
                _navigate(context, const MisClasesGrupalesScreen());
              }),
              _drawerTile(Icons.checklist_rtl, 'Pasar Asistencia', () {
                _navigate(context, const PasarAsistenciaScreen());
              }),
            ],

            // 👑 SECCIÓN ADMIN
            if (role == 'ROLE_ADMIN') ...[
              _sectionTitle('PANEL DE CONTROL'),
              _drawerTile(Icons.admin_panel_settings, 'Gestionar Usuarios', () {}),
              _drawerTile(Icons.payments_outlined, 'Caja y Finanzas', () {}),
              _drawerTile(Icons.analytics, 'Reportes de Asistencia', () {}),
              _drawerTile(Icons.settings, 'Configuración del Gym', () {}),
            ],

            const Divider(),
            _drawerTile(Icons.logout, 'Cerrar Sesión', () {
              // Lógica para limpiar token/rol y volver al login
            }, color: Colors.redAccent),
          ],
        ],
      ),
    );
  }

  // Función privada para manejar la navegación limpia
  void _navigate(BuildContext context, Widget screen) {
    Navigator.pop(context); // Cierra el Drawer
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => screen),
    );
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 16, top: 10, bottom: 5),
      child: Text(
        title,
        style: TextStyle(
            fontSize: 12, fontWeight: FontWeight.bold, color: Colors.grey[600]),
      ),
    );
  }

  Widget _drawerTile(IconData icon, String title, VoidCallback onTap, {Color? color}) {
    return ListTile(
      leading: Icon(icon, color: color ?? Colors.black87),
      title: Text(title, style: TextStyle(color: color, fontWeight: FontWeight.w500)),
      onTap: onTap,
    );
  }

  String _roleLabel() {
    switch (role) {
      case 'ROLE_ADMIN': return 'Administrador de Gimnasio';
      case 'ROLE_TRAINER': return 'Entrenador / Coach';
      case 'ROLE_SOCIO': return 'Socio Activo';
      default: return 'Usuario';
    }
  }
}