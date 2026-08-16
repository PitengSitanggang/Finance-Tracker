import 'package:flutter/material.dart';
import 'routes/app_router.dart';

void main() {
  runApp(const EmeraldFinanceApp());
}

class EmeraldFinanceApp extends StatelessWidget {
  const EmeraldFinanceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'Finance Tracker',
      theme: ThemeData(
        primaryColor: const Color(0xff1b5e20),
        fontFamily: 'Inter', 
      ),
      routerConfig: router,
    );
  }
}

// --- KERANGKA NAVIGASI BAWAH ---


// --- TAMPILAN DASHBOARD SESUAI IMAGE ---
