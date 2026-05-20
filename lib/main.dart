import 'package:flutter/material.dart';
import 'screens/giris_ekrani.dart';

void main() {
  runApp(const OtelRezervasyonApp());
}

class OtelRezervasyonApp extends StatelessWidget {
  const OtelRezervasyonApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Otel Rezervasyon',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.indigo,
      ),
      home: const GirisEkrani(),
    );
  }
}