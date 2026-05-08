import 'package:flutter/material.dart';

class ForgotPasswordScreen extends StatefulWidget {
  // StatefulWidget karena ada TextField dan perlu nyimpen state
  @override
  _ForgotPasswordScreenState createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {

  // controller buat nangkap teks email
  final TextEditingController emailController = TextEditingController();

  // variabel buat nampilin pesan sukses
  bool sudahKirim = false;

  void _kirimReset() {
    if (emailController.text.isEmpty) {
      // kalau email kosong, munculin snackbar
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Email tidak boleh kosong!")),
      );
    } else {
      // kalau ada isinya, tampilin pesan sukses
      setState(() {
        sudahKirim = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Lupa Password")),
      body: Padding(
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

            Text(
              "Masukkan email kamu untuk reset password",
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey),
            ),

            SizedBox(height: 30),

            // form email
            TextField(
              controller: emailController,
              decoration: InputDecoration(
                labelText: "Email",
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 20),

            // tombol kirim
            ElevatedButton(
              onPressed: _kirimReset,
              child: Text("Kirim Link Reset"),
            ),

            SizedBox(height: 20),

            // pesan sukses, muncul kalau sudahKirim = true
            if (sudahKirim)
              Text(
                "Link reset password sudah dikirim! Cek email kamu.",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.green),
              ),

            SizedBox(height: 10),

            // tombol balik ke login
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("Kembali ke Login"),
            ),

          ],
        ),
      ),
    );
  }
}