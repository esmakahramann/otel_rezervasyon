import 'package:flutter/material.dart';
import 'tesekkur_ekrani.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'rezervasyonlar_ekrani.dart';

class OdemeEkrani extends StatefulWidget {
  final String otelAdi;
  final String odaTipi;
  final int fiyat;
  final String kisi;
  final String yatak;
  final List<String> ozellikler;
  final String otelResimUrl;

  const OdemeEkrani({
    super.key,
    required this.otelAdi,
    required this.odaTipi,
    required this.fiyat,
    required this.kisi,
    required this.yatak,
    required this.ozellikler,
    required this.otelResimUrl,
  });

  @override
  State<OdemeEkrani> createState() => _OdemeEkraniState();
}

class _OdemeEkraniState extends State<OdemeEkrani> {
  final _formKey = GlobalKey<FormState>();

  final adController = TextEditingController();
  final soyadController = TextEditingController();
  final emailController = TextEditingController();
  final telefonController = TextEditingController();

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

  void rezervasyonYap() async {
    if (_formKey.currentState!.validate()) {
      var box = Hive.box('rezervasyonlar');

      await box.add({
        'ad': adController.text,
        'soyad': soyadController.text,
        'telefon': telefonController.text,
        'email': emailController.text,
        'otelAdi': widget.otelAdi,
        'odaTipi': widget.odaTipi,
        'fiyat': toplam,
        'kisi': widget.kisi,
        'yatak': widget.yatak,
        'tarih': DateTime.now().toString(),
      });

      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const TesekkurEkrani()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0A1A44),
        foregroundColor: Colors.white,

        actions: [
          IconButton(
            icon: const Icon(Icons.list),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const RezervasyonlarEkrani(),
                ),
              );
            },
          ),
        ],
        title: Row(
          children: [
            Image.asset('assets/images/logo2.jpg', height: 55),
            const SizedBox(width: 10),
            const Text(
              'ÖDEME VE REZERVASYON',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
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
                    Container(
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.08),
                            blurRadius: 15,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Row(
                            children: [
                              Icon(
                                Icons.person,
                                color: Color(0xFF0A1A44),
                                size: 30,
                              ),
                              SizedBox(width: 10),
                              Text(
                                'Misafir Bilgileri',
                                style: TextStyle(
                                  fontSize: 26,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF0A1A44),
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 20),

                          TextFormField(
                            controller: adController,
                            decoration: InputDecoration(
                              labelText: 'Ad',
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                          ),

                          const SizedBox(height: 14),

                          TextFormField(
                            controller: soyadController,
                            decoration: InputDecoration(
                              labelText: 'Soyad',
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                          ),

                          const SizedBox(height: 14),

                          TextFormField(
                            controller: emailController,
                            decoration: InputDecoration(
                              labelText: 'E-posta Adresi',
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                          ),

                          const SizedBox(height: 14),

                          TextFormField(
                            controller: telefonController,
                            decoration: InputDecoration(
                              labelText: 'Telefon',
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                          ),

                          const SizedBox(height: 14),
                        ],
                      ),
                    ),

                    const SizedBox(height: 25),

                    Container(
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.08),
                            blurRadius: 15,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Row(
                            children: [
                              Icon(
                                Icons.credit_card,
                                color: Color(0xFF0A1A44),
                                size: 30,
                              ),
                              SizedBox(width: 10),
                              Text(
                                'Ödeme Bilgileri',
                                style: TextStyle(
                                  fontSize: 26,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF0A1A44),
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 6),
                          const Text('🔒 Güvenli işlem. Bilgileriniz korunur.'),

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
                            width: double.infinity,
                            height: 55,
                            child: ElevatedButton(
                              onPressed: rezervasyonYap,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF0A1A44),
                                foregroundColor: Colors.white,
                                elevation: 8,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(14),
                                ),
                              ),
                              child: const Text(
                                'Rezervasyonu Tamamla',
                                style: TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ],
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
                      widget.otelResimUrl,
                      height: 450,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                    Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.otelAdi,
                            style: const TextStyle(
                              fontSize: 26,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF0A1A44),
                            ),
                          ),

                          const SizedBox(height: 8),

                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFFE8ECF8),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              widget.odaTipi,
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF0A1A44),
                              ),
                            ),
                          ),

                          const SizedBox(height: 20),

                          Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: Colors.grey.shade50,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: Colors.grey.shade300),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Row(
                                  children: [
                                    Icon(
                                      Icons.receipt_long,
                                      color: Color(0xFF0A1A44),
                                    ),
                                    SizedBox(width: 8),
                                    Text(
                                      'Fiyat Detayları',
                                      style: TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),

                                const SizedBox(height: 16),

                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    const Text(
                                      'Oda Fiyatı',
                                      style: TextStyle(fontSize: 16),
                                    ),
                                    Text(
                                      '${widget.fiyat} TL',
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),

                                const SizedBox(height: 10),

                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    const Text(
                                      'Vergi ve Ücretler',
                                      style: TextStyle(fontSize: 16),
                                    ),
                                    Text(
                                      '$vergi TL',
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),

                                const Divider(height: 30),

                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    const Text(
                                      'Toplam Tutar',
                                      style: TextStyle(
                                        fontSize: 22,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Text(
                                      '$toplam TL',
                                      style: const TextStyle(
                                        fontSize: 26,
                                        fontWeight: FontWeight.bold,
                                        color: Color(0xFF0A1A44),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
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
