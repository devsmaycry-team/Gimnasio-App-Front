import 'package:flutter/material.dart';

class PasarAsistenciaScreen extends StatefulWidget {
  const PasarAsistenciaScreen({super.key});

  @override
  State<PasarAsistenciaScreen> createState() => _PasarAsistenciaScreenState();
}

class _PasarAsistenciaScreenState extends State<PasarAsistenciaScreen> {
  // Simulación de datos según el DER: Clase -> InscripcionClases -> Socio
  final List<Map<String, dynamic>> inscritos = [
    {"id": 1, "nombre": "Juan Pérez", "asistio": false},
    {"id": 2, "nombre": "María García", "asistio": false},
    {"id": 3, "nombre": "Ricardo Fort", "asistio": false},
    {"id": 4, "nombre": "Ana Clara", "asistio": false},
  ];

  String claseSeleccionada = "Crossfit - 08:00 AM";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Pasar Asistencia"),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          // Selector de Clase (basado en tabla Clase y horarios_clases)
          _buildClassSelector(),
          
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Row(
              children: [
                Icon(Icons.people_outline, color: Colors.grey),
                SizedBox(width: 8),
                Text("Lista de Inscritos", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              ],
            ),
          ),

          Expanded(
            child: ListView.builder(
              itemCount: inscritos.length,
              itemBuilder: (context, index) {
                return CheckboxListTile(
                  title: Text(inscritos[index]['nombre']),
                  subtitle: const Text("Socio Activo"),
                  secondary: const CircleAvatar(child: Icon(Icons.person)),
                  value: inscritos[index]['asistio'],
                  activeColor: Colors.deepPurple,
                  onChanged: (bool? value) {
                    setState(() {
                      inscritos[index]['asistio'] = value;
                    });
                  },
                );
              },
            ),
          ),

          // Botón para guardar en la tabla Asistencias
          _buildSaveButton(),
        ],
      ),
    );
  }

  Widget _buildClassSelector() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      color: Colors.deepPurple.withOpacity(0.05),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Seleccionar Clase de Hoy", style: TextStyle(fontSize: 12, color: Colors.deepPurple, fontWeight: FontWeight.bold)),
          DropdownButton<String>(
            value: claseSeleccionada,
            isExpanded: true,
            underline: Container(height: 2, color: Colors.deepPurple),
            items: <String>['Crossfit - 08:00 AM', 'Spinning - 10:00 AM', 'Yoga - 18:00 PM']
                .map((String value) {
              return DropdownMenuItem<String>(
                value: value,
                child: Text(value),
              );
            }).toList(),
            onChanged: (newValue) {
              setState(() {
                claseSeleccionada = newValue!;
              });
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSaveButton() {
    return Container(
      padding: const EdgeInsets.all(20),
      width: double.infinity,
      child: ElevatedButton.icon(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 15),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
        icon: const Icon(Icons.save),
        label: const Text("CONFIRMAR ASISTENCIA"),
        onPressed: () {
          _confirmarAsistencia();
        },
      ),
    );
  }

  void _confirmarAsistencia() {
    // Aquí se ejecutaría la lógica para insertar en la tabla Asistencias del DER
    int presentes = inscritos.where((a) => a['asistio'] == true).length;
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("Se registraron $presentes asistencias en $claseSeleccionada"),
        backgroundColor: Colors.green,
      ),
    );
    Navigator.pop(context);
  }
}