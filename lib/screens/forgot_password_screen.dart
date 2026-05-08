import 'package:flutter/material.dart';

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