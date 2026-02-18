import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Crunchyroll Perfiles',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: const PerfilesPage(),
    );
  }
}

class PerfilesPage extends StatefulWidget {
  const PerfilesPage({super.key});

  @override
  State<PerfilesPage> createState() => _PerfilesPageState();
}

class _PerfilesPageState extends State<PerfilesPage> {
  // Lista de perfiles con nombre y avatar (icono)
  List<Map<String, dynamic>> perfiles = [
    {'nombre': 'Victor', 'icono': Icons.person, 'color': Colors.blue},
    {'nombre': 'Ana', 'icono': Icons.person, 'color': Colors.pink},
    {'nombre': 'Carlos', 'icono': Icons.person, 'color': Colors.green},
    {'nombre': 'Laura', 'icono': Icons.person, 'color': Colors.purple},
  ];

  // Lista de iconos disponibles para avatares
  final List<Map<String, dynamic>> iconosDisponibles = [
    {'icono': Icons.person, 'color': Colors.blue, 'nombre': 'Usuario 1'},
    {'icono': Icons.person, 'color': Colors.pink, 'nombre': 'Usuario 2'},
    {'icono': Icons.person, 'color': Colors.green, 'nombre': 'Usuario 3'},
    {'icono': Icons.person, 'color': Colors.purple, 'nombre': 'Usuario 4'},
    {'icono': Icons.person, 'color': Colors.orange, 'nombre': 'Usuario 5'},
    {'icono': Icons.person, 'color': Colors.teal, 'nombre': 'Usuario 6'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Perfiles Crunchyroll Victor',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        centerTitle: true,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Colors.orange,
                Colors.deepOrange,
                Colors.orangeAccent,
              ],
            ),
          ),
        ),
        elevation: 0,
      ),
      body: Container(
        color: Colors.black,
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 40),
              
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 30),
                child: GridView.builder(
                  shrinkWrap: true,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.9,
                    crossAxisSpacing: 20,
                    mainAxisSpacing: 20,
                  ),
                  itemCount: 4,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    return _buildPerfilCard(index);
                  },
                ),
              ),

              const Spacer(),

              Padding(
                padding: const EdgeInsets.only(bottom: 50),
                child: ElevatedButton(
                  onPressed: _mostrarDialogoGestionar,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    elevation: 5,
                  ),
                  child: const Text(
                    'Gestionar',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 2,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPerfilCard(int index) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey.shade900,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: Colors.orange,
          width: 2,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.orange,
            blurRadius: 8,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 70,
            height: 70,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.grey.shade800,
              border: Border.all(
                color: perfiles[index]['color'],
                width: 2,
              ),
            ),
            child: Icon(
              perfiles[index]['icono'],
              size: 40,
              color: perfiles[index]['color'],
            ),
          ),
          const SizedBox(height: 10),
          Text(
            perfiles[index]['nombre'],
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.orange,
            ),
          ),
          Text(
            'Usuario ${index + 1}',
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey.shade400,
            ),
          ),
        ],
      ),
    );
  }

  void _mostrarDialogoGestionar() {
    int perfilSeleccionado = 0;
    String nuevoNombre = perfiles[0]['nombre'];
    Map<String, dynamic> iconoSeleccionado = iconosDisponibles.firstWhere(
      (i) => i['color'] == perfiles[0]['color'],
      orElse: () => iconosDisponibles[0],
    );

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setStateDialog) {
            return AlertDialog(
              title: Text(
                'Gestionar Perfil',
                style: TextStyle(
                  color: Colors.orange,
                  fontWeight: FontWeight.bold,
                ),
              ),
              backgroundColor: Colors.grey.shade900,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
                side: BorderSide(
                  color: Colors.orange,
                  width: 2,
                ),
              ),
              content: SingleChildScrollView(
                child: Container(
                  width: MediaQuery.of(context).size.width * 0.8,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text(
                        'Seleccionar perfil:',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      DropdownButton<int>(
                        value: perfilSeleccionado,
                        dropdownColor: Colors.grey.shade800,
                        style: const TextStyle(color: Colors.white),
                        items: List.generate(4, (index) {
                          return DropdownMenuItem<int>(
                            value: index,
                            child: Text('${perfiles[index]['nombre']} (Usuario ${index + 1})'),
                          );
                        }),
                        onChanged: (value) {
                          setStateDialog(() {
                            perfilSeleccionado = value!;
                            nuevoNombre = perfiles[perfilSeleccionado]['nombre'];
                            iconoSeleccionado = iconosDisponibles.firstWhere(
                              (i) => i['color'] == perfiles[perfilSeleccionado]['color'],
                              orElse: () => iconosDisponibles[0],
                            );
                          });
                        },
                      ),
                      const SizedBox(height: 20),

                      const Text(
                        'Nombre del perfil:',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      TextField(
                        decoration: InputDecoration(
                          hintText: 'Nuevo nombre',
                          hintStyle: const TextStyle(color: Colors.grey),
                          filled: true,
                          fillColor: Colors.grey.shade800,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(
                              color: Colors.orange,
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(
                              color: Colors.orange,
                              width: 2,
                            ),
                          ),
                        ),
                        style: const TextStyle(color: Colors.white),
                        onChanged: (value) {
                          nuevoNombre = value;
                        },
                      ),
                      const SizedBox(height: 20),

                      const Text(
                        'Icono de perfil:',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Container(
                        height: 80,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: iconosDisponibles.length,
                          itemBuilder: (context, index) {
                            return GestureDetector(
                              onTap: () {
                                setStateDialog(() {
                                  iconoSeleccionado = iconosDisponibles[index];
                                });
                              },
                              child: Container(
                                margin: const EdgeInsets.symmetric(horizontal: 8),
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: iconoSeleccionado['color'] == iconosDisponibles[index]['color']
                                        ? Colors.orange
                                        : Colors.transparent,
                                    width: 3,
                                  ),
                                ),
                                child: CircleAvatar(
                                  radius: 25,
                                  backgroundColor: Colors.grey.shade800,
                                  child: Icon(
                                    iconosDisponibles[index]['icono'],
                                    size: 30,
                                    color: iconosDisponibles[index]['color'],
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  child: const Text(
                    'Cancelar',
                    style: TextStyle(color: Colors.red),
                  ),
                ),
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      perfiles[perfilSeleccionado]['nombre'] = nuevoNombre;
                      perfiles[perfilSeleccionado]['icono'] = iconoSeleccionado['icono'];
                      perfiles[perfilSeleccionado]['color'] = iconoSeleccionado['color'];
                    });
                    Navigator.of(context).pop();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                  ),
                  child: const Text('Guardar'),
                ),
              ],
            );
          },
        );
      },
    );
  }
}