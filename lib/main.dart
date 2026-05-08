import 'package:flutter/material.dart'; 
// Import library utama Flutter buat UI (wajib)

void main() {
  runApp(MyApp()); 
  // titik awal app
}

class MyApp extends StatelessWidget {
//  StatelessWidget = tampilan yang ga berubah-ubah

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // root app (kayak “kerangka utama”)

      debugShowCheckedModeBanner: false, 
      // hilangin teks debug 

      home: LoginScreen(), 
      //  LoginScreen
    );
  }
}

class LoginScreen extends StatefulWidget {
  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Login"),
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            TextField(
              controller: emailController,
              decoration: InputDecoration(
                labelText: "Email",
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 15),

            TextField(
              controller: passwordController,
              obscureText: true,
              decoration: InputDecoration(
                labelText: "Password",
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                // sementara kosong dulu
              },
              child: Text("Login"),
            ),

            TextButton(
              onPressed: () {
                // nanti ke forgot password
              },
              child: Text("Lupa Password?"),
            ),
          ],
        ),
      ),
    );
  }
}