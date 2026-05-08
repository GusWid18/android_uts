import 'package:flutter/material.dart';
import 'dashboard_screen.dart';
import 'forgot_password_screen.dart';

class LoginScreen extends StatefulWidget {
  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  // controller buat nangkap teks dari TextField
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  // fungsi login, dipanggil saat tombol ditekan
  void _login() {
    String email = emailController.text;
    String password = passwordController.text;

    if (email == "admin@gmail.com" && password == "123456") {
      // kalau cocok, pindah ke Dashboard
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => DashboardScreen()),
      );
    } else {
      // kalau salah, munculin pesan error
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Email atau password salah!")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Login")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            // form email
            TextField(
              controller: emailController,
              decoration: InputDecoration(
                labelText: "Email",
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 15),

            // form password
            TextField(
              controller: passwordController,
              obscureText: true, // teks jadi ••••
              decoration: InputDecoration(
                labelText: "Password",
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 20),

            // tombol login
            ElevatedButton(
              onPressed: _login,
              child: Text("Login"),
            ),

            // tombol ke lupa password
            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ForgotPasswordScreen()),
                );
              },
              child: Text("Lupa Password?"),
            ),

          ],
        ),
      ),
    );
  }
}