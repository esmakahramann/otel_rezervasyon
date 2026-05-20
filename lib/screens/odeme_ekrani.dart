import 'package:flutter/material.dart';
import 'tesekkur_ekrani.dart';

class OdemeEkrani extends StatefulWidget {
  final String otelAdi;
  final String odaTipi;
  final int fiyat;
  final String kisi;
  final String yatak;
  final List<String> ozellikler;

  const OdemeEkrani({
    super.key,
    required this.otelAdi,
    required this.odaTipi,
    required this.fiyat,
    required this.kisi,
    required this.yatak,
    required this.ozellikler,
  });

  @override
  State<OdemeEkrani> createState() => _OdemeEkraniState();
}

class _OdemeEkraniState extends State<OdemeEkrani> {
  final _formKey = GlobalKey<FormState>();

  int get vergi => (widget.fiyat * 0.10).toInt();
  int get toplam => widget.fiyat + vergi;

  Widget inputAlan(String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextFormField(
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        ),
        validator: (value) =>
            value == null || value.isEmpty ? 'Bu alan zorunludur' : null,
      ),
    );
  }

  void rezervasyonYap() {
    if (_formKey.currentState!.validate()) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Rezervasyon Başarılı'),
          content: Text(
            '${widget.otelAdi} - ${widget.odaTipi} rezervasyonunuz oluşturuldu.\nToplam: $toplam TL',
          ),
          actions: [
            TextButton(
              onPressed: () {
  if (_formKey.currentState!.validate()) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const TesekkurEkrani(),
      ),
    );
  }
},
              child: const Text('Tamam'),
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB),
      appBar: AppBar(title: const Text('Ödeme ve Rezervasyon')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 2,
              child: Form(
                key: _formKey,
                child: ListView(
                  children: [
                    const Text(
                      'Giriş işlemini kim yapacak?',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 20),
                    inputAlan('Ad'),
                    inputAlan('Soyad'),
                    inputAlan('E-posta adresi'),
                    inputAlan('Telefon numarası'),

                    const SizedBox(height: 30),

                    const Text(
                      'Ödeme Bilgileri',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Text('Güvenli işlem. Bilgileriniz korunur.'),
                    const SizedBox(height: 20),
                    inputAlan('Kart üzerindeki ad'),
                    inputAlan('Kart numarası'),

                    Row(
                      children: [
                        Expanded(child: inputAlan('AA/YY')),
                        const SizedBox(width: 12),
                        Expanded(child: inputAlan('CVV')),
                      ],
                    ),

                    inputAlan('Fatura posta kodu'),

                    const SizedBox(height: 20),

                    SizedBox(
                      height: 50,
                      child: ElevatedButton(
                        onPressed: rezervasyonYap,
                        child: const Text('Rezervasyonu Tamamla'),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(width: 24),

            Expanded(
              child: Card(
                elevation: 5,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                clipBehavior: Clip.antiAlias,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Image.network(
                      'https://source.unsplash.com/600x350/?hotel-room',
                      height: 180,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),

                    Padding(
                      padding: const EdgeInsets.all(18),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.otelAdi,
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 8),
                          Text('Seçilen oda: ${widget.odaTipi}'),

                          const Divider(height: 30),

                          Text('Kişi kapasitesi: ${widget.kisi}'),
                          Text('Yatak: ${widget.yatak}'),

                          const SizedBox(height: 10),

                          ...widget.ozellikler.map(
                            (ozellik) => Text('• $ozellik'),
                          ),

                          const Divider(height: 30),

                          const Text(
                            'Fiyat Detayları',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 10),

                          Text('Oda fiyatı: ${widget.fiyat} TL'),
                          Text('Vergiler ve ücretler: $vergi TL'),

                          const SizedBox(height: 10),

                          Text(
                            'Toplam: $toplam TL',
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF0A1A44),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}