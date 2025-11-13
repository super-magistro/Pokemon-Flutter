import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _nameCtrl = TextEditingController();
  bool _stayConnected = false;

  @override
  void initState() {
    super.initState();
    _checkIfConnected();
  }

  /// Vérifie si un utilisateur est déjà connecté
  Future<void> _checkIfConnected() async {
    final prefs = await SharedPreferences.getInstance();
    final savedName = prefs.getString('username');
    final isConnected = prefs.getBool('connected') ?? false;

    if (isConnected && savedName != null) {
      // Si déjà connecté → aller directement à la page d’accueil
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Navigator.pushReplacementNamed(context, '/accueil', arguments: savedName);
      });
    }
  }

  /// Sauvegarde le nom et la connexion
  Future<void> _login() async {
    if (_nameCtrl.text.isEmpty) return;

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('username', _nameCtrl.text);
    await prefs.setBool('connected', _stayConnected);

    Navigator.pushReplacementNamed(context, '/homescreen', arguments: _nameCtrl.text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Connexion")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: _nameCtrl,
              decoration: const InputDecoration(
                labelText: "Ton nom",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            CheckboxListTile(
              title: const Text("Rester connecté"),
              value: _stayConnected,
              onChanged: (value) {
                setState(() {
                  _stayConnected = value ?? false;
                });
              },
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _login,
              child: const Text("Se connecter"),
            ),
          ],
        ),
      ),
    );
  }
}

// //récupérer le nom partout
// import 'package:shared_preferences/shared_preferences.dart';
//
// Future<String?> getSavedUsername() async {
//   final prefs = await SharedPreferences.getInstance();
//   return prefs.getString('username'); // Retourne le nom ou null si rien n'est enregistré
// }