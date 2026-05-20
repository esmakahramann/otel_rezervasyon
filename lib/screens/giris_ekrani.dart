import 'package:flutter/material.dart';
import 'secim_ekrani.dart';
import 'package:google_fonts/google_fonts.dart';


class GirisEkrani extends StatefulWidget {
  const GirisEkrani({super.key});

  @override
  State<GirisEkrani> createState() => _GirisEkraniState();
}

class _GirisEkraniState extends State<GirisEkrani> {
  String secilenSehir = 'İstanbul';
  int yetiskinSayisi = 1;
  int cocukSayisi = 0;
  int odaSayisi = 1;

  DateTime? girisTarihi;
  DateTime? cikisTarihi;
  Widget menuButon(String text) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 6),
    child: ElevatedButton(
      onPressed: () {},
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF0A1A44),
        elevation: 0,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
      child: Text(
        text,
        style: const TextStyle(fontSize: 13),
      ),
    ),
  );
}

  final List<String> sehirler = [
    'İstanbul',
    'Ankara',
    'Antalya',
    'İzmir',
    'Muğla',
    'Nevşehir',
    'Trabzon',
    'Bursa',
    'Van',
    'Konya',
    'Rize',
    'Kayseri',
    'Sivas',
    'Afyonkarahisar',
    'Gaziantep',
    'Mardin',
  ];

Future<void> tarihSec(bool girisMi) async {
  DateTime now = DateTime.now();

  DateTime firstDate = now;

  // 🔥 çıkış seçiliyorsa giriş tarihinden sonra başlasın
  if (!girisMi && girisTarihi != null) {
    firstDate = girisTarihi!.add(const Duration(days: 1));
  }

  DateTime? secilenTarih = await showDatePicker(
    context: context,
    initialDate: firstDate,
    firstDate: firstDate,
    lastDate: DateTime(2027),
  );

  if (secilenTarih != null) {
    setState(() {
      if (girisMi) {
        girisTarihi = secilenTarih;

        // 🔥 eğer çıkış tarihi girişten küçükse sıfırla
        if (cikisTarihi != null &&
            cikisTarihi!.isBefore(girisTarihi!)) {
          cikisTarihi = null;
        }
      } else {
        cikisTarihi = secilenTarih;
      }
    });
  }
}

  String tarihYaz(DateTime? tarih) {
    if (tarih == null) return 'Tarih Seçiniz';
    return '${tarih.day}/${tarih.month}/${tarih.year}';
  }

  void otelAra() {
    if (girisTarihi == null || cikisTarihi == null) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Eksik Bilgi'),
          content: const Text('Lütfen giriş ve çıkış tarihlerini seçiniz.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Tamam'),
            ),
          ],
        ),
      );
      return;
    }

    int gunSayisi = cikisTarihi!.difference(girisTarihi!).inDays;
    if (gunSayisi <= 0) gunSayisi = 1;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => SecimEkrani(
          sehir: secilenSehir,
          odaSayisi: odaSayisi,
          gunSayisi: gunSayisi,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
appBar: AppBar(
  backgroundColor: const Color(0xFF0A1A44),
  foregroundColor: Colors.white,

  title: Row(
    children: [
      Image.asset(
        'assets/images/logo2.jpg', 
        height: 65,
      ),
      const SizedBox(width: 10),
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
 body: Stack(
  children: [
    Positioned.fill(
      child: Image.asset(
        'assets/images/giris_arka_plan.jpg',
        fit: BoxFit.cover,
      ),
    ),

    Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
  'Bavullarını kap yola çık!',
  style: GoogleFonts.poppins(
    fontSize: 45,
    fontWeight: FontWeight.bold,
    color: const Color.fromARGB(255, 1, 36, 100),
    shadows: const [
      Shadow(
        blurRadius: 40,
        color: Color.fromARGB(200, 255, 0, 128),
        offset: Offset(4, 4),
      ),
    ],
  ),
),

          const SizedBox(height: 20),

          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 700),
            child: Card(
              color: Colors.white.withOpacity(0.9),
              elevation: 8,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
              child: Padding(
                padding: const EdgeInsets.all(28),
                child: ListView(
                  shrinkWrap: true,
                  children: [
                    const SizedBox(height: 28),

                    const Text('Şehir Seçiniz'),
                    DropdownButton<String>(
                      value: secilenSehir,
                      isExpanded: true,
                      items: sehirler.map((sehir) {
                        return DropdownMenuItem(
                          value: sehir,
                          child: Text(sehir),
                        );
                      }).toList(),
                      onChanged: (value) {
                        setState(() {
                          secilenSehir = value!;
                        });
                      },
                    ),

                    const SizedBox(height: 20),

                    ElevatedButton(
                      onPressed: () => tarihSec(true),
                      child: Text('Giriş: ${tarihYaz(girisTarihi)}'),
                    ),

                    const SizedBox(height: 10),

                    ElevatedButton(
                      onPressed: () => tarihSec(false),
                      child: Text('Çıkış: ${tarihYaz(cikisTarihi)}'),
                    ),

                    const SizedBox(height: 20),

                    const Text('Yetişkin Sayısı'),
                    DropdownButton<int>(
                      value: yetiskinSayisi,
                      isExpanded: true,
                      items: List.generate(
                        10,
                        (index) => DropdownMenuItem(
                          value: index + 1,
                          child: Text('${index + 1}'),
                        ),
                      ),
                      onChanged: (value) {
                        setState(() {
                          yetiskinSayisi = value!;
                        });
                      },
                    ),

                    const Text('Çocuk Sayısı'),
                    DropdownButton<int>(
                      value: cocukSayisi,
                      isExpanded: true,
                      items: List.generate(
                        11,
                        (index) => DropdownMenuItem(
                          value: index,
                          child: Text('$index'),
                        ),
                      ),
                      onChanged: (value) {
                        setState(() {
                          cocukSayisi = value!;
                        });
                      },
                    ),

                    const Text('Oda Sayısı'),
                    DropdownButton<int>(
                      value: odaSayisi,
                      isExpanded: true,
                      items: List.generate(
                        50,
                        (index) => DropdownMenuItem(
                          value: index + 1,
                          child: Text('${index + 1}'),
                        ),
                      ),
                      onChanged: (value) {
                        setState(() {
                          odaSayisi = value!;
                        });
                      },
                    ),

                    const SizedBox(height: 30),

                    SizedBox(
                      height: 50,
                      child: ElevatedButton(
                        onPressed: otelAra,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF0A1A44),
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text(
                          'Otelleri Listele',
                          style: TextStyle(fontSize: 17),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    ),
  ],
),
    );
  }
}