import 'package:flutter/material.dart';
import '../db/database_helper.dart';
import '../models/user.dart';
import 'login_page.dart';

class RegisterScreen extends StatefulWidget {
  static const String routeName = '/register';

  const RegisterScreen({super.key});
  
  @override
  _RegisterScreenState createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final db = DatabaseHelper.instance;

  String username = '';
  String password = '';
  String email = '';
  String dateNaissance = '';
  DateTime? selectedDate;

  Future<void> _selectDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: DateTime(1950),
      lastDate: now,
    );
    if (picked != null) {
      setState(() {
        selectedDate = picked;
        dateNaissance =
            '${picked.year}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}';
      });
    }
  }

  void _submit() async {
    if (!_formKey.currentState!.validate()) return;
    _formKey.currentState!.save();

    final existing = await db.getUserByUsername(username);
    if (existing != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Nom d\'utilisateur déjà utilisé')),
      );
      return;
    }

    final user = User(
      username: username,
      password: password,
      email: email,
      dateNaissance: dateNaissance,
    );

    await db.createUser(user);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Compte créé, veuillez vous connecter')),
    );
    Navigator.pushReplacementNamed(context, LoginScreen.routeName);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 60),
                  const SizedBox(height: 30),
                  const Text(
                    'Créer un\nCompte',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 30,
                      color: Colors.grey,
                      fontFamily: 'Poppins',
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        "j'ai un compte ? je me connecte ",
                        style: TextStyle(color: Colors.grey),
                      ),
                      GestureDetector(
                        onTap: () =>
                            Navigator.pushReplacementNamed(context, LoginScreen.routeName),
                        child: const Text(
                          'ici',
                          style: TextStyle(
                            color: Colors.blueAccent,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 30),
                  Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        TextFormField(
                          decoration: const InputDecoration(
                            alignLabelWithHint: true,
                            labelText: 'NOM',
                            labelStyle: TextStyle(color: Colors.grey),
                            floatingLabelBehavior: FloatingLabelBehavior.always,
                            hintText: 'Traoré',
                            border: OutlineInputBorder(),
                          ),
                          validator: (v) => (v == null || v.isEmpty) ? 'Requis' : null,
                          onSaved: (v) => username = v!.trim(),
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          decoration: const InputDecoration(
                            alignLabelWithHint: true,
                            labelText: 'EMAIL',
                            labelStyle: TextStyle(color: Colors.grey),
                            floatingLabelBehavior: FloatingLabelBehavior.always,
                            hintText: 'traore@mobileapp.auben.bf',
                            border: OutlineInputBorder(),
                          ),
                          keyboardType: TextInputType.emailAddress,
                          onSaved: (v) => email = v!.trim(),
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          decoration: const InputDecoration(
                            alignLabelWithHint: true,
                            labelText: 'PASSWORD',
                            labelStyle: TextStyle(color: Colors.grey),
                            floatingLabelBehavior: FloatingLabelBehavior.always,
                            hintText: '......',
                            border: OutlineInputBorder(),
                          ),
                          obscureText: true,
                          validator: (v) => (v == null || v.length < 4) ? 'Min 4 caractères' : null,
                          onSaved: (v) => password = v!.trim(),
                        ),
                        const SizedBox(height: 16),
                        InkWell(
                          onTap: _selectDate,
                          child: InputDecorator(
                            decoration: const InputDecoration(
                              labelText: 'DATE DE NAISSANCE',
                              labelStyle: TextStyle(color: Colors.grey),
                              border: OutlineInputBorder(),
                            ),
                            child: Text(
                              selectedDate == null ? 'Select' : dateNaissance,
                              style: const TextStyle(color: Colors.black87),
                            ),
                          ),
                        ),
                        const SizedBox(height: 30),
                        SizedBox(
                          width: double.infinity,
                          height: 48,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF6C30EB),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(6),
                              ),
                            ),
                            onPressed: _submit,
                            child: const Text(
                              'Créer',
                              style: TextStyle(fontSize: 16, color: Colors.white),
                            ),
                          ),
                        ),
                        const SizedBox(height: 60),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
         Stack(
  children: [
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

    
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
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