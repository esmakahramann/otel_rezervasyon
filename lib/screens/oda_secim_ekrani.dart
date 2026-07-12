import 'package:flutter/material.dart';
import 'odeme_ekrani.dart';

class OdaSecimEkrani extends StatelessWidget {
  final String otelAdi;
  final int otelFiyati;
  final int odaSayisi;
  final int gunSayisi;
  final String otelResimUrl;

  Widget menuButon(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6),
      child: ElevatedButton(
        onPressed: () {},
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white,
          foregroundColor: const Color(0xFF0A1A44),
          elevation: 0,
        ),
        child: Text(text),
      ),
    );
  }

  const OdaSecimEkrani({
    super.key,
    required this.otelAdi,
    required this.otelFiyati,
    required this.odaSayisi,
    required this.gunSayisi,
    required this.otelResimUrl,
  });

  @override
  Widget build(BuildContext context) {
    final odalar = [
      {
        'ad': 'Standart Oda   ',
        'kisi': '2 kişilik',
        'yatak': '1 çift kişilik yatak',
        'ekFiyat': 0,
        'resim': 'assets/images/standartoda.jpg',
        'ozellikler': [
          '🔇 Ses Geçirmeyen Odalar',
          '📺 TV',
          '🚭 Sigara İçilmeyen Odalar',
          '',
          '',
          '',
        ],
      },
      {
        'ad': '   Aile Odası   ',
        'kisi': '3-5 kişilik',
        'yatak': '1 çift kişilik yatak + 2 tek kişilik yatak',
        'ekFiyat': 2000,
        'resim': 'assets/images/aile.jpg',
        'ozellikler': [
          '🔇 Ses Geçirmeyen Odalar',
          '🍹 Mini Bar',
          '📺 TV',
          '🚭 Sigara İçilmeyen Odalar',
          '',
          '',
        ],
      },
      {
        'ad': '  Deluxe Oda  ',
        'kisi': '1-2 kişilik',
        'yatak': '1 king size boy yatak',
        'ekFiyat': 4000,
        'resim': 'assets/images/deluxe.jpg',
        'ozellikler': [
          '🔇 Ses Geçirmeyen Odalar',
          '🍹 Mini Bar',
          '📺 TV',
          ' 🍽️ 7/24 Oda Servisi',
          '🛀 Jakuzi',
          '♨️ Sauna',
        ],
      },
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF0A1A44),
        foregroundColor: Colors.white,

        title: Row(
          children: [
            Image.asset('assets/images/logo2.jpg', height: 65),
            const SizedBox(width: 15),
            const Text('SUFUAT OTEL REZERVASYON'),
          ],
        ),

        actions: [
          menuButon('Hakkımızda'),
          menuButon('İletişim'),
          menuButon('Destek'),
          menuButon('Giriş Yap'),
          const SizedBox(width: 10),
        ],
      ),

      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(8),
            color: const Color.fromARGB(117, 221, 240, 240),
            child: Text(
              otelAdi,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 68, 32, 1),
              ),
            ),
          ),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: GridView.builder(
                itemCount: odalar.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 0.62,
                ),
                itemBuilder: (context, index) {
                  final oda = odalar[index];
                  final toplamOdaFiyati =
                      (otelFiyati + (oda['ekFiyat'] as int)) *
                      odaSayisi *
                      gunSayisi;

                  return Card(
                    color: const Color.fromARGB(255, 217, 220, 245),
                    elevation: 4,

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Image.asset(
                          oda['resim'].toString(),
                          height: 280,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                        Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 8,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  oda['ad'].toString(),
                                  style: const TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF0A1A44),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 12),
                              Text(
                                '👥 ${oda['kisi']}',
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Text(
                                '🛏️ ${oda['yatak']}',
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const Text(
                                '📶 Ücretsiz kablosuz internet',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),

                              ...(oda['ozellikler'] as List<String>).map(
                                (ozellik) => Text(
                                  ozellik,
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                              Align(
                                alignment: Alignment.centerRight,
                                child: Text(
                                  '$toplamOdaFiyati TL',
                                  style: const TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF0A1A44),
                                  ),
                                ),
                              ),

                              const SizedBox(height: 12),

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
                                          otelResimUrl: otelResimUrl,
                                        ),
                                      ),
                                    );
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: const Color(0xFF0A1A44),
                                    foregroundColor: Colors.white,
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 14,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  ),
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
          ),
        ],
      ),
    );
  }
}
