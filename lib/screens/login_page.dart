import 'package:flutter/material.dart';
import '../db/database_helper.dart';
import 'signup_page.dart';
import 'home_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';


class LoginScreen extends StatefulWidget {
  static const String routeName = '/login';

  const LoginScreen({super.key});
  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  String _email = '';
  String _password = '';
  bool _loading = false;
  final db = DatabaseHelper.instance;

 void _submit() async {
  if (!_formKey.currentState!.validate()) return;
  _formKey.currentState!.save();
  setState(() { _loading = true; });
  


  await Future.delayed(const Duration(milliseconds: 300));
  setState(() { _loading = false; });

final user = await db.getUserByEmail(_email);

if (user == null) {
  _showError('Utilisateur non trouvé');
  setState(() => _loading = false);
  return;
}

if (user.password != _password) {
  _showError('Mot de passe incorrect');
  setState(() => _loading = false);
  return;
}

final prefs = await SharedPreferences.getInstance();
await prefs.setBool('loggedIn', true);

Navigator.pushReplacementNamed(context, HomeScreen.routeName, arguments: user);

}


  void _showError(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      resizeToAvoidBottomInset: false, 
      body: Stack(
        children: [
      
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 80), 
                  const Text(
                    'Se connecter',
                    textAlign: TextAlign.center,
                    
                    style: TextStyle(
                      fontSize: 30,
                      color: Colors.grey,
                      fontFamily: 'Poppins',
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Connectez-vous pour continuer',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.grey),
                  ),
                  const SizedBox(height: 30),
                  Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        Align(
  alignment: Alignment.centerLeft, 
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const Text(
        'MAIL',
        textAlign: TextAlign.start,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: Colors.grey,
        ),
      ),
      const SizedBox(height: 2),
      TextFormField(
        decoration: const InputDecoration(
          hintText: 'traore@mobileapp.auben.bf',
          hintStyle: TextStyle(color: Color.fromARGB(255, 137, 135, 135)),
          filled: true,
          fillColor: Color(0xFFE5E5E5),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        ),
        validator: (v) => (v == null || v.isEmpty) ? 'Requis' : null,
        onSaved: (v) => _email = v!.trim(),
                        ),
                          ],
                      ),
                     ),
 const SizedBox(height: 25),
     Align(
  alignment: Alignment.centerLeft,
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const Text(
        'PASSWORD',
        textAlign: TextAlign.start,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: Colors.grey,
        ),
      ),
      const SizedBox(height: 6), 
      TextFormField(
        decoration: const InputDecoration(
          hintText: '......',
          hintStyle: TextStyle(color: Color.fromARGB(255, 137, 135, 135)),
          filled: true,
          fillColor: Color(0xFFE5E5E5),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        ),
        obscureText: true,
        validator: (v) => (v == null || v.isEmpty) ? 'Requis' : null,
        onSaved: (v) => _password = v!.trim(),
      ),
    ],
  ),
),

                        const SizedBox(height: 25),
                        SizedBox(
                          width: double.infinity,
                          height: 48,
                          child: _loading
                              ? const Center(child: CircularProgressIndicator())
                              : ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: const Color(0xFF6C30EB),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                  ),
                                  onPressed: _submit,
                                  child: const Text(
                                    'Se connecter',
                                    style: TextStyle(
                                      fontSize: 16,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                        ),
                        const SizedBox(height: 12),
                        TextButton(
                          onPressed: () =>
                              Navigator.pushNamed(context, RegisterScreen.routeName),
                          child: const Text('Créer un compte'),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 60), 
                ],
              ),
            ),
          ),
   
 Stack(
  children: [
    // Fond violet
    Positioned(
      top: 0,
      left: 0,
      right: 0,
      height: 130, 
      child: Container(
        color: const Color(0xFFD9C8F3),
      ),
    ),

    Positioned(
      top: 5,
      left: 1,
      child: Image.asset(
        'assets/image/logo.png',
        width: 200,
        height: 150,
        fit: BoxFit.contain,
      ),
    ),
    
       Positioned(
      top: 70,
      right: 20,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: List.generate(6, (_) => Container(
          width: 48,
          height: 2,
          margin: const EdgeInsets.symmetric(vertical: 2),
          color: Colors.black87,
        )),
      ),
    ),
  ],
),

          Align(
        alignment: Alignment.bottomCenter,
        child: Container(
          color: Colors.black,
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 14),
          child: const Text(
            'auben@2025',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white, fontSize: 13),
          ),
        ),
      ),
        ],
      ),
    );
  }
}
