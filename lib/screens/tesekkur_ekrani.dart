import 'package:flutter/material.dart';
import 'giris_ekrani.dart';

class TesekkurEkrani extends StatelessWidget {
  const TesekkurEkrani({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0A1A44),
        foregroundColor: Colors.white,

        title: Row(
          children: [
            Image.asset('assets/images/logo2.jpg', height: 55),
            const SizedBox(width: 10),
            const Text(
              'SUFUAT OTEL REZERVASYON',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset('assets/images/son.jpg', fit: BoxFit.cover),
          ),

          Positioned.fill(
            child: Container(color: Colors.white.withOpacity(0.75)),
          ),

          Center(
            child: Container(
              width: 500,
              padding: const EdgeInsets.all(30),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(25),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.15),
                    blurRadius: 18,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.check_circle,
                    color: Color.fromARGB(255, 14, 124, 17),
                    size: 90,
                  ),
                  const SizedBox(height: 20),

                  const Text(
                    'REZERVASYONUNUZ BAŞARIYLA TAMAMLANMIŞTIR',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0A1A44),
                    ),
                  ),

                  const SizedBox(height: 15),

                  const Text(
                    'SUFUAT FİRMASI İYİ TATİLLER DİLER!',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                  ),

                  const SizedBox(height: 30),

                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const GirisEkrani(),
                          ),
                          (route) => false,
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(255, 4, 2, 134),
                        foregroundColor: Colors.white,
                      ),
                      child: const Text('ÇIKIŞ YAP'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
