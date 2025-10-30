import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Material App',
      home: const Inicio(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class Inicio extends StatelessWidget {
  const Inicio({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('App Login'),
      ),
      body: const Cuerpo(),
    );
  }
}

class Cuerpo extends StatelessWidget {
  const Cuerpo({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: NetworkImage(
            'https://images.unsplash.com/photo-1501785888041-af3ef285b470?auto=format&fit=crop&w=800&q=80',
          ),
          fit: BoxFit.cover,
        ),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            titulo(),
            campouser(),
            campocontrasena(),
            botonlogin(),
          ],
        ),
      ),
    );
  }
}

Widget titulo() {
  return Container(
    child: Center(
      child: Text(
        'Login',
        style: TextStyle(
          fontSize: 32,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
    ),
  );
}

Widget campouser() {
  return Container(
    padding: EdgeInsets.symmetric(horizontal: 35, vertical: 20),
      child: TextField(
        style: TextStyle(color: Colors.white),
       
        decoration: InputDecoration(
          border: OutlineInputBorder(),
          hintText: 'Usuario',
          hintStyle: TextStyle(color: Colors.white),
          fillColor: Colors.black.withOpacity(0.7),
          filled: true,
        ),
      )
  );
}

Widget campocontrasena() {
  return Container(
    padding: EdgeInsets.symmetric(horizontal: 35, vertical: 20),
      child: TextField(
        style: TextStyle(color: Colors.white),
       obscureText: true,
        decoration: InputDecoration(
          border: OutlineInputBorder(),
          hintText: 'Ingresa tu contraseña',
          hintStyle: TextStyle(color: Colors.white),
          fillColor: Colors.black.withOpacity(0.7),
          filled: true,
        ),
      )
  );
}

Widget botonlogin() {
  return ElevatedButton(
    onPressed: () {},
    child: Text('Iniciar Sesión'),
    style: ElevatedButton.styleFrom(
      padding: EdgeInsets.symmetric(horizontal: 50, vertical: 15),
      textStyle: TextStyle(fontSize: 18),
      backgroundColor: Colors.black.withOpacity(0.7),
      foregroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      )

    )
  );
}



