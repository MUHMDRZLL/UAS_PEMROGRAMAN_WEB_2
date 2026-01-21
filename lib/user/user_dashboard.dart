import 'package:flutter/material.dart';
import 'package:flutter/material.dart';
import 'donasi_form.dart';

class UserDashboard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Dashboard Donatur")),
      body: Center(
        child: ElevatedButton(
          child: Text("Buat Donasi Baru"),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => DonasiForm()),
            );
          },
        ),
      ),
    );
  }
}


class UserDashboard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Dashboard Donatur")),
      body: Center(
        child: Text("Selamat Datang, Donatur"),
      ),
    );
  }
}
