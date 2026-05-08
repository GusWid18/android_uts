import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LoginScreen(), // halaman pertama yang muncul
    );
  }
}

class LoginScreen extends StatefulWidget {
  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  // controller = wadah nangkap teks dari TextField
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  // fungsi login, dipanggil saat tombol Login ditekan
  void _login() {
    String email = emailController.text;       // ambil teks email
    String password = passwordController.text; // ambil teks password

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
              onPressed: _login, // panggil fungsi _login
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

// -------------------- DASHBOARD --------------------

class DashboardScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Dashboard"),
        automaticallyImplyLeading: false, // sembunyiin tombol back
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.dashboard, size: 80, color: Colors.blue),
            SizedBox(height: 20),
            Text(
              "Selamat Datang, Admin!",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text("Kamu berhasil login 🎉"),
            SizedBox(height: 40),
            // tombol logout, balik ke halaman login
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: Text("Logout"),
            ),
          ],
        ),
      ),
    );
  }
}

// -------------------- LUPA PASSWORD --------------------

class ForgotPasswordScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Lupa Password")),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.lock_reset, size: 80, color: Colors.orange),
              SizedBox(height: 20),
              Text(
                "Reset Password",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10),
              Text("Fitur ini akan segera tersedia"),
              SizedBox(height: 40),
              // tombol balik ke login
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: Text("Kembali ke Login"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}