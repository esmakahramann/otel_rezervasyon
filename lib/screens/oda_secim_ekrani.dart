import 'package:flutter/material.dart';
import 'odeme_ekrani.dart';

class OdaSecimEkrani extends StatelessWidget {
  final String otelAdi;
  final int otelFiyati;
  final int odaSayisi;
  final int gunSayisi;

  const OdaSecimEkrani({
    super.key,
    required this.otelAdi,
    required this.otelFiyati,
    required this.odaSayisi,
    required this.gunSayisi,
  });

  @override
  Widget build(BuildContext context) {
    final odalar = [
      {
        'ad': 'Standart Oda',
        'kisi': '1-2 kişilik',
        'yatak': '1 çift kişilik yatak',
        'ekFiyat': 0,
        'resim': 'https://source.unsplash.com/600x400/?hotel-room,luxury',
      },
      {
        'ad': 'Aile Odası',
        'kisi': '3-5 kişilik',
        'yatak': '1 çift kişilik yatak + 2 tek kişilik yatak',
        'ekFiyat': 2000,
        'resim': 'https://source.unsplash.com/600x400/?family-hotel-room',
      },
      {
        'ad': 'Deluxe Oda',
        'kisi': '1-2 kişilik',
        'yatak': '1 king size boy yatak',
        'ekFiyat': 4000,
        'resim': 'https://source.unsplash.com/600x400/?deluxe-hotel-room',
      },
    ];

    return Scaffold(
      appBar: AppBar(title: Text(otelAdi)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.builder(
          itemCount: odalar.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: 0.55,
          ),
          itemBuilder: (context, index) {
            final oda = odalar[index];
           final toplamOdaFiyati =
    (otelFiyati + (oda['ekFiyat'] as int)) * odaSayisi*gunSayisi;

            return Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              clipBehavior: Clip.antiAlias,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image.network(
                    oda['resim'].toString(),
                    height: 150,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          oda['ad'].toString(),
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text('👥 ${oda['kisi']}'),
                        Text('🛏️ ${oda['yatak']}'),
                        const Text('📶 Ücretsiz kablosuz internet'),
                        const SizedBox(height: 20),
                        Align(
                          alignment: Alignment.centerRight,
                          child: Text(
                            '$toplamOdaFiyati TL',
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => OdemeEkrani(
                                    otelAdi: otelAdi,
                                    odaTipi: oda['ad'].toString(),
                                    fiyat: toplamOdaFiyati,
                                    kisi: oda['kisi'].toString(),
                                    yatak: oda['yatak'].toString(),
                                    ozellikler: const [
                                      'Ücretsiz kablosuz internet',
                                      'Kahvaltı dahil',
                                    ],
                                  ),
                                ),
                              );
                            },
                            child: const Text('Bu Odayı Seç'),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}