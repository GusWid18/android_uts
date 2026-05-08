import 'package:flutter/material.dart';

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
              "Welcome, Admin!",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            SizedBox(height: 10),

            Text("Gas ngopi"),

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