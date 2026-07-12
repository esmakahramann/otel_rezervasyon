import 'package:flutter/material.dart';
import 'dart:ui';

class OtelKarti extends StatelessWidget {
  final String ad;
  final int fiyat;
  final double puan;
  final String aciklama;
  final String resimUrl;
  final VoidCallback onSec;

  const OtelKarti({
    super.key,
    required this.ad,
    required this.fiyat,
    required this.puan,
    required this.aciklama,
    required this.resimUrl,
    required this.onSec,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(10),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(16)),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 100, sigmaY: 100),
          child: Container(
            color: const Color.fromARGB(255, 0, 17, 168).withOpacity(0.1),
            child: Column(
              children: [
                Image.network(
                  resimUrl,
                  height: 450,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),

                ListTile(
                  title: Text(
                    ad,
                    style: const TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        aciklama,
                        style: const TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.w400,
                          color: Colors.black87,
                        ),
                      ),

                      Row(
                        children: List.generate(
                          puan.round(),
                          (index) => const Icon(
                            Icons.star,
                            color: Colors.amber,
                            size: 18,
                          ),
                        ),
                      ),

                      Text(
                        'Fiyat: $fiyat TL',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF0A1A44),
                        ),
                      ),
                    ],
                  ),

                  trailing: ElevatedButton(
                    onPressed: onSec,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF0A1A44),
                      foregroundColor: Colors.white,

                      minimumSize: const Size(155, 45),

                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 12,
                      ),
                    ),
                    child: const Text('Seç', style: TextStyle(fontSize: 18)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
