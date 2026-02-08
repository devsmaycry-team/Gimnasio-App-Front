import 'package:flutter/material.dart';
// Asegúrate de importar el screen de asistencia aquí:
import 'pasar_asistencia_screen.dart'; 

class MisClasesGrupalesScreen extends StatefulWidget {
  const MisClasesGrupalesScreen({super.key});

  @override
  State<MisClasesGrupalesScreen> createState() => _MisClasesGrupalesScreenState();
}

class _MisClasesGrupalesScreenState extends State<MisClasesGrupalesScreen> {
  // Datos basados en el DER (Clase + horarios_clases + InscripcionClases)
  List<Map<String, dynamic>> misClases = [
    {
      "clase_id": 101,
      "nombre": "Funcional Pro",
      "cupo_maximo": 20,
      "horario": "Lun - Mie - Vie | 08:00 - 09:00",
      "inscriptos": [
        {"nombre": "Juan Pérez", "socio_id": "S001"},
        {"nombre": "Ana García", "socio_id": "S005"},
        {"nombre": "Luis Lopez", "socio_id": "S012"},
      ],
    },
    {
      "clase_id": 102,
      "nombre": "Spinning HIIT",
      "cupo_maximo": 15,
      "horario": "Mar - Jue | 19:00 - 20:00",
      "inscriptos": List.generate(15, (i) => {"nombre": "Socio $i", "socio_id": "S$i"}),
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Mis Clases Dictadas"),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: misClases.length,
        itemBuilder: (context, index) {
          final clase = misClases[index];
          final int numInscriptos = (clase['inscriptos'] as List).length;
          final bool estaLlena = numInscriptos >= clase['cupo_maximo'];

          return Card(
            margin: const EdgeInsets.only(bottom: 20),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            child: ExpansionTile(
              leading: CircleAvatar(
                backgroundColor: estaLlena ? Colors.red.shade100 : Colors.green.shade100,
                child: Icon(
                  estaLlena ? Icons.group_off : Icons.group,
                  color: estaLlena ? Colors.red : Colors.green,
                ),
              ),
              title: Text(clase['nombre'], style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(clase['horario']),
              trailing: Text("$numInscriptos / ${clase['cupo_maximo']}"),
              children: [
                const Divider(),
                // ... (Cabecera de Socios Inscriptos igual a tu código)
                ... (clase['inscriptos'] as List).map((socio) => ListTile(
                  dense: true,
                  leading: const Icon(Icons.person_outline, size: 20),
                  title: Text(socio['nombre']),
                  subtitle: Text("ID: ${socio['socio_id']}"),
                )),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      ElevatedButton.icon(
                        onPressed: () => _showFormClase(clase: clase),
                        icon: const Icon(Icons.edit),
                        label: const Text("Editar Clase"),
                      ),
                      // --- BOTÓN ACTUALIZADO CON NAVEGACIÓN ---
                      TextButton.icon(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const PasarAsistenciaScreen(),
                            ),
                          );
                        }, 
                        icon: const Icon(Icons.list_alt, color: Colors.deepPurple),
                        label: const Text("Pasar Lista", style: TextStyle(color: Colors.deepPurple)),
                      ),
                    ],
                  ),
                )
              ],
            ),
          );
        },
      ),
      // ... (Resto del código del FAB y el Modal igual)
    );
  }

  // (Aquí iría tu función _showFormClase...)
  void _showFormClase({Map<String, dynamic>? clase}) { /* Tu lógica de modal */ }
}