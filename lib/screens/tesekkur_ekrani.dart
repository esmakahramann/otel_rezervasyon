import 'package:flutter/material.dart';

class TesekkurEkrani extends StatelessWidget {
  const TesekkurEkrani({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('REZERVASYONUNUZ BAŞARIYLA TAMAMLANDI.')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.network(
              'https://source.unsplash.com/600x400/?vacation,holiday',
              height: 280,
              fit: BoxFit.cover,
            ),
            const SizedBox(height: 30),
            const Text(
              'SUFUAT FİRMASI İYİ TATİLLER DİLER!',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Color(0xFF0A1A44),
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}