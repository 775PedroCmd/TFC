import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:animate_do/animate_do.dart';

class MenuDrawer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SlideInLeft(
      duration: Duration(milliseconds: 500),
      child: Drawer(
        child: Column(
          children: [
            UserAccountsDrawerHeader(
              decoration: BoxDecoration(color: Colors.pinkAccent),
              accountName: Text(
                "Usuário",
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              accountEmail: Text(
                "usuario@email.com",
                style: GoogleFonts.poppins(color: Colors.white),
              ),
              currentAccountPicture: const CircleAvatar(
                backgroundColor: Colors.white,
                child: Icon(Icons.person, size: 40, color: Colors.pinkAccent),
              ),
            ),
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  ListTile(
                    leading: Icon(Icons.person, color: Colors.pinkAccent),
                    title: Text("Perfil", style: GoogleFonts.poppins()),
                    onTap: () {
                      Navigator.pushNamed(context, '/perfil');
                    },
                  ),
                  ListTile(
                    leading: Icon(Icons.home, color: Colors.pinkAccent),
                    title: Text("Início", style: GoogleFonts.poppins()),
                    onTap: () {
                      Navigator.of(context).pushReplacementNamed('/home');
                    },
                  ),
                  ListTile(
                    leading: Icon(Icons.calendar_today, color: Colors.pinkAccent),
                    title: Text("Consultas", style: GoogleFonts.poppins()),
                    onTap: () {
                      Navigator.of(context).pushReplacementNamed('/consultas');
                    },
                  ),
                  ListTile(
                    leading: const Icon(Icons.healing, color: Colors.pinkAccent),
                    title: Text("Sintomas", style: GoogleFonts.poppins()),
                    onTap: () {
                      Navigator.of(context).pushReplacementNamed('/sintomas');
                    },
                  ),
                  ListTile(
                    leading: const Icon(Icons.medical_services, color: Colors.pinkAccent),
                    title: Text("Médicos", style: GoogleFonts.poppins()),
                    onTap: () {
                      Navigator.of(context).pushReplacementNamed('/medicos');
                    },
                  ),
                  ListTile(
                    leading: const Icon(Icons.description, color: Colors.pinkAccent),
                    title: Text("Exames", style: GoogleFonts.poppins()),
                    onTap: () {
                      Navigator.pushNamed(context, '/exames');
                    },
                  ),
                  ListTile(
                    leading: const Icon(Icons.local_hospital, color: Colors.pinkAccent),
                    title: Text(
                      "Pré-Natal",
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: Colors.black87,
                      ),
                    ),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.pinkAccent),
                    onTap: () {
                      Navigator.pushNamed(context, '/prenatal');
                    },
                  ),
                  ListTile(
                    leading: const Icon(Icons.vaccines_rounded, color: Colors.pinkAccent, size: 28),
                    title: Text(
                      "Vacinas",
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: Colors.black87,
                      ),
                    ),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.pinkAccent),
                    onTap: () {
                      Navigator.of(context).pushNamed('/vacinas');
                    },
                  ),
                  Divider(),
                  ListTile(
                    leading: const Icon(Icons.settings, color: Colors.pinkAccent),
                    title: Text("Configurações", style: GoogleFonts.poppins()),
                    onTap: () {
                      Navigator.pushNamed(context, '/configuracoes');
                    },
                  ),
                  ListTile(
                    leading: const Icon(Icons.exit_to_app, color: Colors.pinkAccent),
                    title: Text("Sair", style: GoogleFonts.poppins()),
                    onTap: () {
                      Navigator.of(context).pushNamedAndRemoveUntil('/login', (route) => false);
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class MainScreen extends StatelessWidget {
  final Widget child;
  const MainScreen({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: MenuDrawer(),
      body: child,
    );
  }
}

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.pinkAccent,
      iconTheme: const IconThemeData(color: Colors.white),
      title: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.favorite, color: Colors.white),
          const SizedBox(width: 8),
          Text(
            "Gestar+",
            style: GoogleFonts.poppins(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ],
      ),
      centerTitle: true,
      leading: Builder(
        builder: (context) => Container(
          margin: const EdgeInsets.all(8),
          decoration: const BoxDecoration(
            color: Colors.pinkAccent,
            shape: BoxShape.circle,
          ),
          child: IconButton(
            icon: const Icon(Icons.menu),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
