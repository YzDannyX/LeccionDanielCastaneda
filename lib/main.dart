import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Añadir Tareas',
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        scaffoldBackgroundColor: const Color(0xFFF5F6FA),
      ),
      home: const TaskPage(),
    );
  }
}

class TaskPage extends StatefulWidget {
  const TaskPage({super.key});

  @override
  State<TaskPage> createState() => _TaskPageState();
}

class _TaskPageState extends State<TaskPage> {
  final TextEditingController _controller = TextEditingController();

  List<Map<String, dynamic>> tareas = [];

  void agregarTarea() {
    if (_controller.text.trim().isEmpty) return;

    setState(() {
      tareas.add({
        'titulo': _controller.text,
        'completada': false,
      });
    });

    _controller.clear();
  }

  void completarTarea(int index) {
    setState(() {
      tareas[index]['completada'] =
          !tareas[index]['completada'];
    });
  }

  void eliminarTarea(int index) {
    setState(() {
      tareas.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Gestor de Tareas'),
        centerTitle: true,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Campo de texto
            TextField(
              controller: _controller,
              decoration: InputDecoration(
                hintText: 'Escribe una nueva tarea',
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                prefixIcon: const Icon(Icons.task_alt),
              ),
            ),

            const SizedBox(height: 12),

            // Botón
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: agregarTarea,
                icon: const Icon(Icons.add),
                label: const Text('Agregar tarea'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // 👉 TÍTULO DE LA LISTA
            const Text(
              'Lista de tareas',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            // Lista de tareas
            Expanded(
              child: tareas.isEmpty
                  ? const Center(
                      child: Text(
                        'No hay tareas registradas',
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.black54,
                        ),
                      ),
                    )
                  : ListView.builder(
                      itemCount: tareas.length,
                      itemBuilder: (context, index) {
                        return Card(
                          margin: const EdgeInsets.only(bottom: 10),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: ListTile(
                            leading: Checkbox(
                              value: tareas[index]['completada'],
                              onChanged: (value) {
                                completarTarea(index);
                              },
                            ),
                            title: Text(
                              tareas[index]['titulo'],
                              style: TextStyle(
                                fontSize: 16,
                                decoration: tareas[index]['completada']
                                    ? TextDecoration.lineThrough
                                    : TextDecoration.none,
                              ),
                            ),
                            trailing: IconButton(
                              icon: const Icon(
                                Icons.delete_outline,
                                color: Colors.red,
                              ),
                              onPressed: () {
                                eliminarTarea(index);
                              },
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}