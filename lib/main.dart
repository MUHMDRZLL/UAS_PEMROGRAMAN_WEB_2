import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';

import 'splash/splash_page.dart';
import 'auth/login_page.dart';
import 'auth/register_page.dart';
import 'user/user_dashboard.dart';
import 'admin/admin_dashboard.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  if (kIsWeb) {
    await Firebase.initializeApp(
      options: const FirebaseOptions(
        apiKey: "AIzaSyD2FkUUDIA4Cg-noxnqw0I8lUXQY0qa7tk",
        appId: "1:357726208495:web:e7c65c6347963973eab61a", // Nilai ini asumsi, sebaiknya sesuaikan dengan Firebase Console
        messagingSenderId: "357726208495",
        projectId: "donasiku-19c28",
        storageBucket: "donasiku-19c28.firebasestorage.app",
        databaseURL: "https://donasiku-19c28-default-rtdb.firebaseio.com",
      ),
    );
  } else {
    await Firebase.initializeApp();
  }

  runApp(DonasiKuApp());
}

class DonasiKuApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'DonasiKu',
      initialRoute: '/',
      routes: {
        '/': (context) => SplashPage(),
        '/login': (context) => LoginPage(),
        '/register': (context) => RegisterPage(),
        '/user': (context) => UserDashboard(),
        '/admin': (context) => AdminDashboard(),
      },
    );
  }
}
