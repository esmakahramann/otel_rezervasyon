import 'package:flutter/material.dart';
import 'screens/giris_ekrani.dart';
import 'package:hive_flutter/hive_flutter.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();
  await Hive.openBox('rezervasyonlar');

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