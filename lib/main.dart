import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart'; // Certifique-se de gerar este arquivo corretamente

// Importações das suas telas
import 'package:gestar/prenatal/preNatal.dart' show PreNatalPage;
import 'package:gestar/sintomas/sintomas.dart';
import 'package:gestar/login/login.dart';
import 'package:gestar/home/home.dart';
import 'package:gestar/menu/menu.dart';
import 'package:gestar/consultas/consultas.dart';
import 'package:gestar/cadastro/cadastro.dart';
import 'package:gestar/exames/exames.dart';
import 'package:gestar/Medicos/medicos.dart';
import 'package:gestar/vacina/Vacinas.dart' show TelaVacinasGestante;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Inicialização do Firebase com opções explícitas
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Gestar+',
      theme: ThemeData(
        primarySwatch: Colors.pink,
      ),
      initialRoute: '/login',
      routes: {
        '/': (context) => LoginScreen(),
        '/login': (context) => LoginScreen(),
        '/home': (context) => MainScreen(child: Home()),
        '/consultas': (context) => MainScreen(child: ConsultasScreen()),
        '/sintomas': (context) => MainScreen(child: TelaSintomas()),
        '/cadastro': (context) => MainScreen(child: TelaCadastroGestante()),
        '/exames': (context) => MainScreen(child: TelaExamesGestante()),
        '/medicos': (context) => MainScreen(child: MedicosPage()),
        '/preNatal': (context) => MainScreen(child: PreNatalPage()),
        '/vacinas': (context) => MainScreen(child: TelaVacinasGestante()),
      },
    );
  }
}

// Componente que coloca o menu lateral em todas as páginas (menos no login)
class MainScreen extends StatelessWidget {
  final Widget child;
  const MainScreen({required this.child});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: MenuDrawer(), // Menu lateral
      appBar: AppBar(
        title: Text("Gestar+"),
      ),
      body: child,
    );
  }
}