import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class Orden {
  final String id;
  final String tecnico;
  final String area;
  final String prioridad;
  final String descripcion;

  Orden({
    required this.id,
    required this.tecnico,
    required this.area,
    required this.prioridad,
    required this.descripcion,
  });
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Órdenes de Mantenimiento',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.blue,
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _formKey = GlobalKey<FormState>();

  final _idController = TextEditingController();
  final _tecnicoController = TextEditingController();
  final _areaController = TextEditingController();
  final _descripcionController = TextEditingController();

  String _prioridad = 'Baja';

  final List<Orden> _ordenes = [];

  void _registrarOrden() {
    if (_formKey.currentState!.validate()) {
      final nuevaOrden = Orden(
        id: _idController.text,
        tecnico: _tecnicoController.text,
        area: _areaController.text,
        prioridad: _prioridad,
        descripcion: _descripcionController.text,
      );

      setState(() {
        _ordenes.add(nuevaOrden);
      });

      _formKey.currentState!.reset();
      _idController.clear();
      _tecnicoController.clear();
      _areaController.clear();
      _descripcionController.clear();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Orden registrada correctamente")),
      );
    }
  }

  void _eliminarOrden(int index) {
    setState(() {
      _ordenes.removeAt(index);
    });
  }

  Color _colorPrioridad(String prioridad) {
    switch (prioridad) {
      case 'Alta':
        return Colors.red;
      case 'Media':
        return Colors.orange;
      default:
        return Colors.green;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Órdenes de Mantenimiento"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Registro de Orden",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Card(
              elevation: 3,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      TextFormField(
                        controller: _idController,
                        decoration:
                            const InputDecoration(labelText: "ID de Orden"),
                        validator: (value) =>
                            value == null || value.isEmpty
                                ? "Campo obligatorio"
                                : null,
                      ),
                      TextFormField(
                        controller: _tecnicoController,
                        decoration:
                            const InputDecoration(labelText: "Técnico"),
                        validator: (value) =>
                            value == null || value.isEmpty
                                ? "Campo obligatorio"
                                : null,
                      ),
                      TextFormField(
                        controller: _areaController,
                        decoration:
                            const InputDecoration(labelText: "Área o Equipo"),
                        validator: (value) =>
                            value == null || value.isEmpty
                                ? "Campo obligatorio"
                                : null,
                      ),
                      DropdownButtonFormField<String>(
                        value: _prioridad,
                        decoration: const InputDecoration(
                            labelText: "Nivel de Prioridad"),
                        items: ['Baja', 'Media', 'Alta']
                            .map(
                              (p) => DropdownMenuItem(
                                value: p,
                                child: Text(p),
                              ),
                            )
                            .toList(),
                        onChanged: (value) {
                          setState(() {
                            _prioridad = value!;
                          });
                        },
                      ),
                      TextFormField(
                        controller: _descripcionController,
                        decoration: const InputDecoration(
                            labelText: "Descripción del trabajo"),
                        maxLines: 3,
                        validator: (value) =>
                            value == null || value.isEmpty
                                ? "Campo obligatorio"
                                : null,
                      ),
                      const SizedBox(height: 15),
                      ElevatedButton.icon(
                        onPressed: _registrarOrden,
                        icon: const Icon(Icons.save),
                        label: const Text("Registrar Orden"),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 25),
            const Text(
              "Órdenes Registradas",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            _ordenes.isEmpty
                ? const Text("No hay órdenes registradas.")
                : ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: _ordenes.length,
                    itemBuilder: (context, index) {
                      final orden = _ordenes[index];
                      return Card(
                        child: ExpansionTile(
                          leading: Icon(
                            Icons.build,
                            color: _colorPrioridad(orden.prioridad),
                          ),
                          title: Text("Orden #${orden.id}"),
                          subtitle: Text("Técnico: ${orden.tecnico}"),
                          children: [
                            ListTile(
                              title: Text("Área: ${orden.area}"),
                            ),
                            ListTile(
                              title:
                                  Text("Prioridad: ${orden.prioridad}"),
                            ),
                            ListTile(
                              title:
                                  Text("Descripción: ${orden.descripcion}"),
                            ),
                            TextButton.icon(
                              onPressed: () => _eliminarOrden(index),
                              icon: const Icon(Icons.delete,
                                  color: Colors.red),
                              label: const Text(
                                "Eliminar",
                                style: TextStyle(color: Colors.red),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
          ],
        ),
      ),
    );
  }
}

