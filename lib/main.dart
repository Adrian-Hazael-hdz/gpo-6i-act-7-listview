import 'package:flutter/material.dart';

void main() => runApp(AppPChop());

class AppPChop extends StatelessWidget {
  const AppPChop({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'proveedores PChop Hernandez',
      home: Proveedores(),
    );
  }
} // fin clase AppPChop

class Proveedores extends StatelessWidget {
  const Proveedores({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
  // Título con estilo de texto en negro
  title: const Text(
    'Proveedores: PChop Hernandez',
    style: TextStyle(color: Colors.black),
  ),
  // Color de fondo morado claro
  centerTitle: true,
  backgroundColor: const Color.fromARGB(255, 130, 72, 184), 
  // Icono de computadora a la izquierda (leading)
  leading: const Icon(
    Icons.emoji_people,
    color: Colors.black,
  ),
  // Lista de acciones a la derecha
  actions: [
    IconButton(
      icon: const Icon(Icons.phone, color: Colors.black),
      onPressed: () {},
    ),
    IconButton(
      icon: const Icon(Icons.shopping_cart, color: Colors.black),
      onPressed: () {},
    ),
    IconButton(
      icon: const Icon(Icons.memory, color: Colors.black), // Icono de chip
      onPressed: () {},
    ),
  ],
),
body: ListView.builder(
  padding: const EdgeInsets.all(20),
  itemCount: 5,
  itemBuilder: (context, index) {
    // Colores que combinan con AppBar azul/púrpura y fondo blanco
    List<Color> palette = [
      Colors.indigo.shade400,
      Colors.deepPurple.shade400,
      Colors.blue.shade600,
      Colors.purple.shade400,
      Colors.blueAccent.shade700,
    ];

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: palette[index],
            blurRadius: 10,
            offset: const Offset(0, 4), // Sombra hacia abajo para dar relieve
          ),
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
        leading: Icon(
          Icons.person, 
          color: palette[index], 
          size: 30
        ),
        title: Text(
          "Proveedor ${index + 1}",
          style: const TextStyle(
            fontWeight: FontWeight.bold, 
            color: Colors.black87
          ),
        ),
        subtitle: const Text("Disponible ahora"),
        trailing: Icon(
          Icons.arrow_forward_ios, 
          size: 14, 
          color: palette[index]
        ),
        onTap: () {
          // Acción al tocar
        },
      ),
    );
  },
)


    );
  }
} // fin clase proveedores
