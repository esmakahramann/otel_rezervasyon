import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

class RezervasyonlarEkrani extends StatelessWidget {
  const RezervasyonlarEkrani({super.key});

  @override
  Widget build(BuildContext context) {
    final box = Hive.box('rezervasyonlar');

    return Scaffold(
      appBar: AppBar(
        title: const Text('Rezervasyonlarım'),
        backgroundColor: const Color(0xFF0A1A44),
        foregroundColor: Colors.white,
      ),
      body: box.isEmpty
          ? const Center(
              child: Text(
                'Henüz rezervasyon yok',
                style: TextStyle(fontSize: 20),
              ),
            )
          : ListView.builder(
              itemCount: box.length,
              itemBuilder: (context, index) {
                final veri = box.getAt(index) as Map;

                return Card(
                  margin: const EdgeInsets.all(12),
                  child: ListTile(
                    title: Text(
                      veri['otelAdi'] ?? '',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Ad: ${veri['ad'] ?? ''}'),
                        Text('Soyad: ${veri['soyad'] ?? ''}'),
                        Text('Mail: ${veri['email'] ?? ''}'),
                        Text('Telefon: ${veri['telefon'] ?? ''}'),
                        Text('Oda Tipi: ${veri['odaTipi'] ?? ''}'),
                        Text('Fiyat: ${veri['fiyat'] ?? 0} TL'),
                        Text(
                          'Tarih: ${veri['tarih'] != null ? veri['tarih'].toString().substring(0, 10) : ''}',
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
