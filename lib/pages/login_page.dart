import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController(); // 1. Tambahan Controller Password
  final TextEditingController _levelController = TextEditingController();
  final TextEditingController _rankController = TextEditingController();
  final TextEditingController _roleController = TextEditingController();
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Form(
        key: formKey,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center, 
            children: [
              Text(
                'BERSERK', 
                style: GoogleFonts.metalMania( 
                  fontSize: 40, 
                  fontWeight: FontWeight.bold,
                  color: const Color.fromARGB(255, 99, 13, 13),
              ),
              ),
              TextFormField(
                controller: _nameController,
                decoration: InputDecoration(label: Text('Name')),
                validator: (value) {
                  if (value == null || value.isEmpty){
                    return "Nama harus diisi";
                  }
                  if (value.length < 4){
                    return "jumlah karakter kurang dari 4!";
                  }
                  return null;
                },
              ),
              
              // 2. Tambahan Field Password Di Sini
              TextFormField(
                controller: _passwordController,
                obscureText: true, // Fitur ini bikin tulisannya jadi titik-titik rahasia
                decoration: InputDecoration(label: Text('Password')),
                validator: (value) {
                  if (value == null || value.isEmpty){
                    return "Password harus diisi";
                  }
                  // Validasi wajib dari tugas: minimal 8 karakter
                  if (value.length < 8){
                    return "Password minimal terdiri dari 8 karakter!";
                  }
                  return null;
                },
              ),

              TextFormField(
                controller: _levelController,
                decoration: InputDecoration(label: Text('Level')),
                keyboardType: TextInputType.number, // Biar keyboard yang muncul angka
                validator: (value) {
                  if (value == null || value.isEmpty){
                    return "Level harus diisi";
                  }
                  if (value.length < 1){ // Ubah jadi 1 biar level 1-9 bisa masuk
                    return "jumlah karakter kurang!";
                  }
                  // Validasi dari tugas: Level hanya boleh di isi angka
                  if (!RegExp(r'^[0-9]+$').hasMatch(value)) {
                    return "Level hanya boleh di isi angka!";
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: _rankController,
                decoration: InputDecoration(label: Text('Rank')),
                validator: (value) {
                  if (value == null || value.isEmpty){
                    return "Rank harus diisi";
                  }
                  if (value.length < 1){
                    return "jumlah karakter kurang!";
                  }
                  // Validasi dari tugas: Rank hanya boleh di isi huruf bukan angka
                  if (!RegExp(r'^[a-zA-Z]+$').hasMatch(value)) {
                    return "Rank hanya boleh di isi huruf bukan angka!";
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: _roleController,
                decoration: InputDecoration(label: Text('Role')),
                validator: (value) {
                  if (value == null || value.isEmpty){
                    return "role harus diisi";
                  }
                  if (value.length < 4){
                    return "jumlah karakter kurang dari 4!";
                  }
                  return null;
                },
              ),
              SizedBox(height: 20),
              SizedBox(
                width: double.infinity, // Biar tombolnya panjang
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 99, 13, 13), // Warnanya disamain sama tema Berserk
                  ),
                  onPressed: () {
                    if(formKey.currentState!.validate()){
                      final int levelValue = int.tryParse(_levelController.text) ?? 0;
                      Navigator.pushReplacementNamed(context, "/", arguments: {
                        "name": _nameController.text,
                        "level": levelValue,
                        "rank": _rankController.text.toUpperCase(), // Biar rank selalu kapital (misal: SSS)
                        "role": _roleController.text
                      });
                    }
                  }, 
                  child: Text('Login', style: TextStyle(color: Colors.white, fontSize: 18))
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}