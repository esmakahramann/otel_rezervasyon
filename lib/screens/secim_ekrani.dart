import 'package:flutter/material.dart';
import '../models/otel.dart';
import '../widgets/otel_karti.dart';
import 'oda_secim_ekrani.dart';

class SecimEkrani extends StatefulWidget {
  final String sehir;
  final int odaSayisi;
  final int gunSayisi;

  const SecimEkrani({
    super.key,
    required this.sehir,
    required this.odaSayisi,
    required this.gunSayisi,
  });

  @override
  State<SecimEkrani> createState() => _SecimEkraniState();
}

class _SecimEkraniState extends State<SecimEkrani> {
  List<String> secilenHizmetler = [];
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
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        child: Text(text),
      ),
    );
  }

  final List<String> hizmetSecenekleri = [
    'Kahvaltı dahil',
    'Her şey dahil',
    'Otopark',
    'Havaalanına ulaşım servisi dahil',
    'Kapalı havuz',
    'Spor salonu',
    'Şehir merkezine yakın',
    'Klima',
  ];

  List<Otel> otelListesiOlustur() {
    int ucsMaliyetHesapla(Otel otel) {
      return otel.fiyat;
    }

    Map<String, List<Otel>> sehirOtelleri = {
      'İstanbul': [
        Otel(
          ad: 'Bosphorus Palace',
          fiyat: 1800,
          puan: 4.8,
          aciklama: 'Boğaz manzaralı lüks otel',
          resimUrl:
              'https://dynamic-media-cdn.tripadvisor.com/media/photo-o/30/6b/b6/6b/caption.jpg?w=1200&h=-1&s=1',
          hizmetler: [
            'Otopark',
            'Spor salonu',
            'Kahvaltı dahil',
            'Şehir merkezine yakın',
            'Kapalı havuz',
            'Havaalanına ulaşım servisi dahil',
          ],
        ),
        Otel(
          ad: 'Taksim City Hotel',
          fiyat: 950,
          puan: 4.2,
          aciklama: 'Merkezi konum',
          resimUrl:
              'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/partner-images/03/f1/d2ff3679b00820692349bbde0480f489eaf8fb1c6bc8dbb9973d3c4d1b33.jpeg',
          hizmetler: ['Otopark', 'Kahvaltı dahil', 'Şehir merkezine yakın'],
        ),
        Otel(
          ad: 'Golden Horn Hotel',
          fiyat: 1200,
          puan: 4.5,
          aciklama: 'Haliç manzaralı',
          resimUrl:
              'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/hotelier-images/f3/dd/b6bf3fe089760e8bc088f189bdf632b56586078010b306c42cd3bdd582f8.jpeg',
          hizmetler: [
            'Otopark',
            'Kahvaltı dahil',
            'Şehir merkezine yakın',
            'Havaalanına ulaşım servisi dahil',
          ],
        ),
        Otel(
          ad: 'Kadıköy Suit',
          fiyat: 800,
          puan: 4.1,
          aciklama: 'Uygun fiyatlı konaklama',
          resimUrl:
              'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/hotelier-images/66/f0/f3514ee1b78b1bb86e93102aa78331a4dcf9a1232e6fc9c8a57575c9c8a7.jpeg',
          hizmetler: ['Otopark', 'Şehir merkezine yakın'],
        ),
        Otel(
          ad: 'Sultanahmet Inn',
          fiyat: 1100,
          puan: 4.4,
          aciklama: 'Tarihi bölgeye yakın',
          resimUrl:
              'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/partner-images/7f/2e/912a3cfc8b3f07a3a470519a2b9d4707e2c6d1465dc85112b57776ea94e5.jpeg',
          hizmetler: [
            'Kahvaltı dahil',
            'Şehir merkezine yakın',
            'Havaalanına ulaşım servisi dahil',
          ],
        ),
        Otel(
          ad: 'Marmara Deluxe',
          fiyat: 2000,
          puan: 4.9,
          aciklama: 'Deluxe hizmet',
          resimUrl:
              'https://dynamic-media-cdn.tripadvisor.com/media/photo-o/1c/b7/69/50/spread-over-85-acres.jpg?w=1200&h=-1&s=1',
          hizmetler: [
            'Otopark',
            'Spor salonu',
            'Kahvaltı dahil',
            'Kapalı havuz',
            'Havaalanına ulaşım servisi dahil',
          ],
        ),
        Otel(
          ad: 'Blue Mosque Hotel',
          fiyat: 1000,
          puan: 4.3,
          aciklama: 'Turistik bölge',
          resimUrl:
              'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/partner-images/9f/bd/8736585d1c4bd98ad3c36326d075bf21bccdf6b4efef798f8c403a04858a.jpeg',
          hizmetler: ['Kahvaltı dahil', 'Şehir merkezine yakın'],
        ),
        Otel(
          ad: 'Asia Comfort',
          fiyat: 700,
          puan: 4.0,
          aciklama: 'Ekonomik otel',
          resimUrl:
              'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/partner-images/12/d5/9b384a0d05f8d9bfc3f223bed8bc727c90d81b5470c49fb6317e7af38645.jpeg',
          hizmetler: ['Otopark'],
        ),
      ],

      'Antalya': [
        Otel(
          ad: 'Sea Star Resort',
          fiyat: 1500,
          puan: 4.7,
          aciklama: 'Denize sıfır tatil',
          resimUrl:
              'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/partner-images/19/8f/7ddc917fe3224883aa390381df0245cda0390012f32593f4c54d172178f2.jpeg',
          hizmetler: [
            'Otopark',
            'Spor salonu',
            'Kahvaltı dahil',
            'Her şey dahil',
            'Kapalı havuz',
          ],
        ),
        Otel(
          ad: 'Lara Beach Hotel',
          fiyat: 1700,
          puan: 4.8,
          aciklama: 'Her şey dahil',
          resimUrl:
              'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/partner-images/bf/2d/3bb5a20dab27cbcd0fc4ceffb7e768ebb3d73e541c2a221dd344eaebc480.jpeg',
          hizmetler: [
            'Otopark',
            'Spor salonu',
            'Kahvaltı dahil',
            'Her şey dahil',
            'Kapalı havuz',
            'Havaalanına ulaşım servisi dahil',
          ],
        ),
        Otel(
          ad: 'Kemer Garden',
          fiyat: 900,
          puan: 4.2,
          aciklama: 'Doğa içinde',
          resimUrl:
              'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/hotelier-images/1e/ce/519d61d5e0bbd481407c03abf3c641054f680de0b8cd3c67fa93dcff638e.jpeg',
          hizmetler: ['Otopark', 'Kahvaltı dahil'],
        ),
        Otel(
          ad: 'Side Palace',
          fiyat: 1300,
          puan: 4.5,
          aciklama: 'Aile oteli',
          resimUrl:
              'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/hotelier-images/77/1b/2e5dd521d481f99742bd173703db548b67a096e5ecca700b49f1e6f2ccf2.jpeg',
          hizmetler: [
            'Otopark',
            'Kahvaltı dahil',
            'Her şey dahil',
            'Kapalı havuz',
          ],
        ),
        Otel(
          ad: 'Alanya Sun',
          fiyat: 850,
          puan: 4.1,
          aciklama: 'Ekonomik tatil',
          resimUrl:
              'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/partner-images/89/5b/19b6a883adf0149861c3ba01a676add2dc1de3ec07de38c35aca2f60b9df.jpeg',
          hizmetler: ['Otopark', 'Kahvaltı dahil'],
        ),
        Otel(
          ad: 'Akdeniz Deluxe',
          fiyat: 2100,
          puan: 5.0,
          aciklama: 'Lüks resort',
          resimUrl:
              'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/hotelier-images/50/cd/36a3e15819f996261ecf952bbac9b1b8d65fce177dac2360a9816bbdf2bf.jpeg',
          hizmetler: [
            'Otopark',
            'Spor salonu',
            'Kahvaltı dahil',
            'Her şey dahil',
            'Kapalı havuz',
            'Havaalanına ulaşım servisi dahil',
          ],
        ),
        Otel(
          ad: 'Palm Hotel',
          fiyat: 1000,
          puan: 4.3,
          aciklama: 'Havuzlu otel',
          resimUrl:
              'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/partner-images/0b/b0/2d22cfeb4266b81c3af4cdea0f929e6e8179eea7086c5289f060a136d25e.jpeg',
          hizmetler: ['Otopark', 'Kahvaltı dahil', 'Kapalı havuz'],
        ),
        Otel(
          ad: 'Blue Coast',
          fiyat: 1200,
          puan: 4.4,
          aciklama: 'Sahil yakınında',
          resimUrl:
              'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/partner-images/01/6b/2716c623c56b941b4ee15df8332b8fa155e9dbb56470cd207317c34519d4.jpeg',
          hizmetler: ['Otopark', 'Kahvaltı dahil', 'Her şey dahil'],
        ),
      ],

      'Ankara': [
        Otel(
          ad: 'Baroes Hotels',
          fiyat: 1600,
          puan: 4.6,
          aciklama: 'Merkezi konumda lüks otel',
          resimUrl:
              'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/partner-images/af/ad/e2dc38b599bb39030046999b42f6c307bc8f21a561018acae85c85cd256c.jpeg',
          hizmetler: [
            'Otopark',
            'Spor salonu',
            'Kahvaltı dahil',
            'Şehir merkezine yakın',
            'Kapalı havuz',
          ],
        ),
        Otel(
          ad: 'Radisson Blu Ankara',
          fiyat: 1400,
          puan: 4.5,
          aciklama: 'Şehir merkezinde konforlu otel',
          resimUrl:
              'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/partner-images/13/d9/0bfa3ed9bf5fabe3c69a8f0777f0c20a33ba6d5e6401c8b7075823867a40.jpeg',
          hizmetler: [
            'Otopark',
            'Spor salonu',
            'Kahvaltı dahil',
            'Şehir merkezine yakın',
          ],
        ),
        Otel(
          ad: 'JW Marriot Ankara',
          fiyat: 1200,
          puan: 4.3,
          aciklama: 'İş seyahatleri için uygun',
          resimUrl:
              'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/partner-images/95/7a/fee78e10797bb440cc2fbb019e6c8da755366882af913dfb6299107923de.jpeg',
          hizmetler: [
            'Otopark',
            'Kahvaltı dahil',
            'Şehir merkezine yakın',
            'Havaalanına ulaşım servisi dahil',
          ],
        ),
        Otel(
          ad: 'Farabi Hotel',
          fiyat: 850,
          puan: 4.0,
          aciklama: 'Uygun fiyatlı şehir oteli',
          resimUrl:
              'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/partner-images/00/7c/bb50e7133af3fd906bba6cfc8ee45e1f5810b7fd8e4549563845fc2464b4.jpeg',
          hizmetler: ['Otopark', 'Şehir merkezine yakın'],
        ),
        Otel(
          ad: 'Divan Ankara',
          fiyat: 900,
          puan: 4.1,
          aciklama: 'Kızılay’a yakın konaklama',
          resimUrl:
              'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/partner-images/82/73/a452eb6bc4c6b58cd6c976d7f41eb5ab51efe993954b8d84056619b07718.jpeg',
          hizmetler: ['Kahvaltı dahil', 'Şehir merkezine yakın'],
        ),
        Otel(
          ad: 'Başkent Palace',
          fiyat: 1800,
          puan: 4.7,
          aciklama: 'Lüks ve modern odalar',
          resimUrl:
              'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/hotelier-images/8d/1d/acb4db950e040042ea65dac0220d5409c074795191d65c108cc5ebde8651.jpeg',
          hizmetler: [
            'Otopark',
            'Spor salonu',
            'Kahvaltı dahil',
            'Şehir merkezine yakın',
            'Kapalı havuz',
            'Havaalanına ulaşım servisi dahil',
          ],
        ),
      ],
      'İzmir': [
        Otel(
          ad: 'Swissotel İzmir',
          fiyat: 2100,
          puan: 4.9,
          aciklama: 'Denize yakın lüks otel',
          resimUrl:
              'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/partner-images/94/72/b62affad9e6fcc64e1f044a1d351ab7e2d0d373b00f34a6aa8fad2c65506.jpeg',
          hizmetler: [
            'Otopark',
            'Spor salonu',
            'Kahvaltı dahil',
            'Şehir merkezine yakın',
            'Kapalı havuz',
            'Havaalanına ulaşım servisi dahil',
          ],
        ),
        Otel(
          ad: 'Ramada İzmir',
          fiyat: 1300,
          puan: 4.4,
          aciklama: 'Konforlu şehir oteli',
          resimUrl:
              'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/hotelier-images/03/ea/310585a6a21f7618a0448ea680f11e1c90144f5bb64fdad756214453fcd5.jpeg',
          hizmetler: [
            'Otopark',
            'Spor salonu',
            'Kahvaltı dahil',
            'Şehir merkezine yakın',
          ],
        ),
        Otel(
          ad: 'Kordon Hotel',
          fiyat: 1100,
          puan: 4.2,
          aciklama: 'Kordon’a yakın konum',
          resimUrl:
              'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/partner-images/cb/4a/c796a018683ff7a43f79fee8509f827a260c356665821159b76335192688.jpeg',
          hizmetler: ['Kahvaltı dahil', 'Şehir merkezine yakın'],
        ),
        Otel(
          ad: 'Alsancak Suit',
          fiyat: 950,
          puan: 4.1,
          aciklama: 'Merkezi ve uygun fiyatlı',
          resimUrl:
              'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/partner-images/b1/7e/9d959373ce5b04079df72ea9e34d6a2ca315ff7e0f894d526a357fd9a8a5.jpeg',
          hizmetler: ['Otopark', 'Şehir merkezine yakın'],
        ),
        Otel(
          ad: 'Ege Palace',
          fiyat: 1500,
          puan: 4.5,
          aciklama: 'Modern odalar',
          resimUrl:
              'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/partner-images/f3/6b/4715b3f62c47bded726b7482f154f4ec3fb388d09fa5e5c05e5c51bdeb0b.jpeg',
          hizmetler: [
            'Otopark',
            'Spor salonu',
            'Kahvaltı dahil',
            'Kapalı havuz',
            'Havaalanına ulaşım servisi dahil',
          ],
        ),
      ],

      'Muğla': [
        Otel(
          ad: 'Muğla Resort',
          fiyat: 2200,
          puan: 4.8,
          aciklama: 'Denize sıfır tatil oteli',
          resimUrl:
              'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/partner-images/76/d1/a06e20290233730a28426c1caa6f17ad0f71f4a1cfcede4141f0c68cf0f6.jpeg',
          hizmetler: [
            'Otopark',
            'Spor salonu',
            'Kahvaltı dahil',
            'Her şey dahil',
            'Kapalı havuz',
            'Havaalanına ulaşım servisi dahil',
          ],
        ),
        Otel(
          ad: 'Marmaris Blue Hotel',
          fiyat: 1700,
          puan: 4.5,
          aciklama: 'Sahil yakınında konaklama',
          resimUrl:
              'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/partner-images/a9/30/77bede56e549827f109a57d9dc342dc0ba956ff8081cb175ff57ba6a8958.jpeg',
          hizmetler: [
            'Otopark',
            'Kahvaltı dahil',
            'Her şey dahil',
            'Kapalı havuz',
          ],
        ),
        Otel(
          ad: 'Fethiye Garden',
          fiyat: 1400,
          puan: 4.3,
          aciklama: 'Doğa içinde huzurlu otel',
          resimUrl:
              'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/partner-images/66/ca/6178dbafa9c80fe3dcea0988b9f1c9d771fe5a984041e8b3b4d11eb67197.jpeg',
          hizmetler: ['Otopark', 'Kahvaltı dahil', 'Kapalı havuz'],
        ),
        Otel(
          ad: 'Dalaman Airport Hotel',
          fiyat: 1000,
          puan: 4.0,
          aciklama: 'Havalimanına yakın',
          resimUrl:
              'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/hotelier-images/a9/53/759febc9bfa8193f1e85d58d3820b26265e7f65aca864b964dea2debb01a.jpeg',
          hizmetler: [
            'Otopark',
            'Kahvaltı dahil',
            'Havaalanına ulaşım servisi dahil',
          ],
        ),
        Otel(
          ad: 'Akyaka Suit',
          fiyat: 1250,
          puan: 4.2,
          aciklama: 'Sessiz ve sakin konaklama',
          resimUrl:
              'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/partner-images/ac/cf/f4c944c7652e581319a0739b5a018ec6acb3d1e82bee1b2460644afd8349.jpeg',
          hizmetler: ['Otopark', 'Kahvaltı dahil'],
        ),
        Otel(
          ad: 'Muğla Deluxe',
          fiyat: 1900,
          puan: 4.6,
          aciklama: 'Lüks tatil hizmeti',
          resimUrl:
              'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/partner-images/d2/6a/0be314b66b1e9ee88c1b0ca036d61f76935b9ff02147ca0efb53d0f3beb8.jpeg',
          hizmetler: [
            'Otopark',
            'Spor salonu',
            'Kahvaltı dahil',
            'Her şey dahil',
            'Kapalı havuz',
          ],
        ),
      ],

      'Nevşehir': [
        Otel(
          ad: 'Kapadokya Cave Hotel',
          fiyat: 1600,
          puan: 4.7,
          aciklama: 'Taş oda deneyimi',
          resimUrl:
              'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/partner-images/64/18/0a811ad0af1ec61c14eb2de26db3168ac6d4369a1c2471b232d131ff8668.jpeg',
          hizmetler: [
            'Otopark',
            'Kahvaltı dahil',
            'Havaalanına ulaşım servisi dahil',
          ],
        ),
        Otel(
          ad: 'Göreme Palace',
          fiyat: 1450,
          puan: 4.5,
          aciklama: 'Balon manzaralı otel',
          resimUrl:
              'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/partner-images/0f/26/07282281c04502402f85239f9927ff2e911a32241ba57c5cc905a5d0f1f0.jpeg',
          hizmetler: ['Otopark', 'Kahvaltı dahil', 'Şehir merkezine yakın'],
        ),
        Otel(
          ad: 'Ürgüp Stone Hotel',
          fiyat: 1200,
          puan: 4.3,
          aciklama: 'Tarihi taş konak',
          resimUrl:
              'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/partner-images/cc/1b/75aaa170d30c6060d34cc7bc7af2b73ff0942e3c89d1b63fa156e3213339.jpeg',
          hizmetler: ['Kahvaltı dahil', 'Şehir merkezine yakın'],
        ),
        Otel(
          ad: 'Nevşehir Comfort',
          fiyat: 850,
          puan: 4.0,
          aciklama: 'Ekonomik konaklama',
          resimUrl:
              'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/hotelier-images/ca/e5/6406812e2dab68a256a7e9ce26f2ad6e4f59ef90dd1933953f24c3f9652f.jpeg',
          hizmetler: ['Otopark'],
        ),
      ],

      'Trabzon': [
        Otel(
          ad: 'Uzungöl Resort',
          fiyat: 1500,
          puan: 4.6,
          aciklama: 'Doğa manzaralı otel',
          resimUrl:
              'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/partner-images/2e/3b/b6cfe44e33cd46c5bb5e2bf892efcf73f05a9b3925625ae6ba18e35bfb88.jpeg',
          hizmetler: ['Otopark', 'Kahvaltı dahil', 'Kapalı havuz'],
        ),
        Otel(
          ad: 'Trabzon Ramada',
          fiyat: 1300,
          puan: 4.4,
          aciklama: 'Konforlu şehir oteli',
          resimUrl:
              'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/hotelier-images/cb/a0/f23427d78ef66d4275bc6c28c65af84b1133f325d8868f7295715779cfca.jpeg',
          hizmetler: [
            'Otopark',
            'Spor salonu',
            'Kahvaltı dahil',
            'Şehir merkezine yakın',
          ],
        ),
        Otel(
          ad: 'Karadeniz Palace',
          fiyat: 1100,
          puan: 4.2,
          aciklama: 'Deniz manzaralı',
          resimUrl:
              'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/partner-images/99/bc/cae3d1da9c75d3fb33903d570969c025917a95c4adaaa957f4611e3724a2.jpeg',
          hizmetler: ['Kahvaltı dahil', 'Şehir merkezine yakın'],
        ),
        Otel(
          ad: 'Sümela Hotel',
          fiyat: 900,
          puan: 4.0,
          aciklama: 'Uygun fiyatlı otel',
          resimUrl:
              'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/partner-images/4f/5e/4d74a058604d8f90569001aab29d603215d408200de26a053afc959dc79b.jpeg',
          hizmetler: ['Otopark'],
        ),
        Otel(
          ad: 'Yeşil Vadi Otel',
          fiyat: 1000,
          puan: 4.1,
          aciklama: 'Doğa içinde konaklama',
          resimUrl:
              'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/hotelier-images/53/6f/d78b6cdb00494376cd117c9760a07f60bb07c343d4e3ff69c7255810d2de.jpeg',
          hizmetler: ['Otopark', 'Kahvaltı dahil'],
        ),
      ],

      'Bursa': [
        Otel(
          ad: 'Bursa Hilton',
          fiyat: 1700,
          puan: 4.6,
          aciklama: 'Lüks şehir oteli',
          resimUrl:
              'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/partner-images/af/c5/746ea0fa986f514e53cebbe10772315bd89d24598d3e3c9fbae3c7d18490.jpeg',
          hizmetler: [
            'Otopark',
            'Spor salonu',
            'Kahvaltı dahil',
            'Şehir merkezine yakın',
            'Kapalı havuz',
          ],
        ),
        Otel(
          ad: 'Uludağ Mountain Hotel',
          fiyat: 2000,
          puan: 4.8,
          aciklama: 'Kayak tatili için uygun',
          resimUrl:
              'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/hotelier-images/3a/5d/9b70d9c102fed334167716c2eb66ed0c391e8e899723869f14e8e3ebdb47.jpeg',
          hizmetler: [
            'Otopark',
            'Spor salonu',
            'Kahvaltı dahil',
            'Her şey dahil',
            'Kapalı havuz',
          ],
        ),
        Otel(
          ad: 'Osmangazi Suit',
          fiyat: 850,
          puan: 4.0,
          aciklama: 'Merkezi konaklama',
          resimUrl:
              'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/partner-images/19/da/edd7333f52cc74b87e9ce5a2c7bfeb8aa77ec22d7e6f892d78e8d2e94b0d.jpeg',
          hizmetler: ['Otopark', 'Şehir merkezine yakın'],
        ),
        Otel(
          ad: 'Green Bursa Hotel',
          fiyat: 1000,
          puan: 4.2,
          aciklama: 'Doğa dostu otel',
          resimUrl:
              'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/partner-images/ad/22/fc967fed98d01153da7ee283218c0dd5b9323714b1dc5adaf61ea6d0cf13.jpeg',
          hizmetler: ['Otopark', 'Kahvaltı dahil'],
        ),
      ],

      'Van': [
        Otel(
          ad: 'Double Tree By Hilton Otel Van',
          fiyat: 1100,
          puan: 4.4,
          aciklama: 'Göl manzaralı otel',
          resimUrl:
              'https://dynamic-media-cdn.tripadvisor.com/media/photo-o/0a/d7/f0/b7/night-view.jpg?w=900&h=500&s=1',
          hizmetler: ['Otopark', 'Kahvaltı dahil', 'Şehir merkezine yakın'],
        ),
        Otel(
          ad: 'Dedeman Van Resort Hotel',
          fiyat: 1500,
          puan: 4.6,
          aciklama: 'Lüks şehir oteli',
          resimUrl:
              'https://images.unsplash.com/photo-1551882547-ff40c63fe5fa?q=80&w=1200',
          hizmetler: [
            'Otopark',
            'Spor salonu',
            'Kahvaltı dahil',
            'Kapalı havuz',
          ],
        ),
        Otel(
          ad: 'Ramada by Wyndham Van',
          fiyat: 950,
          puan: 4.1,
          aciklama: 'Turistik bölgelere yakın',
          resimUrl:
              'https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?q=80&w=1200',
          hizmetler: ['Otopark', 'Kahvaltı dahil'],
        ),
        Otel(
          ad: 'The Conforium Hotel Van',
          fiyat: 750,
          puan: 4.0,
          aciklama: 'Ekonomik konaklama',
          resimUrl:
              'https://images.unsplash.com/photo-1566073771259-6a8506099945?q=80&w=1200',
          hizmetler: ['Otopark'],
        ),
      ],

      'Konya': [
        Otel(
          ad: 'Konya Dedeman',
          fiyat: 1400,
          puan: 4.5,
          aciklama: 'Modern şehir oteli',
          resimUrl:
              'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/partner-images/84/d5/f4c82ae22939a87f5669014edb3a1760d498faba8459a3cd51357439a7db.jpeg',
          hizmetler: [
            'Otopark',
            'Spor salonu',
            'Kahvaltı dahil',
            'Şehir merkezine yakın',
          ],
        ),
        Otel(
          ad: 'Hilton Garden Inn',
          fiyat: 1100,
          puan: 4.3,
          aciklama: 'Merkezi konum',
          resimUrl:
              'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/hotelier-images/c4/66/12ba275301549195e1c22db368f5ff65a425c88354eed1b6a4f1445840de.jpeg',
          hizmetler: ['Otopark', 'Kahvaltı dahil', 'Şehir merkezine yakın'],
        ),
        Otel(
          ad: 'Dündar',
          fiyat: 900,
          puan: 4.1,
          aciklama: 'Uygun fiyatlı otel',
          resimUrl:
              'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/partner-images/71/ea/d70cf22e86f72fa652356f3095bcce77673aaeb91a8687f4079dc27a64e7.jpeg',
          hizmetler: ['Otopark', 'Kahvaltı dahil'],
        ),
        Otel(
          ad: 'Konya Ramada',
          fiyat: 1300,
          puan: 4.4,
          aciklama: 'Konforlu konaklama',
          resimUrl:
              'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/partner-images/62/e2/30329b487daf21b27e1164138a36c2dde70582116e4278e1103fa3fc042f.jpeg',
          hizmetler: ['Otopark', 'Spor salonu', 'Kahvaltı dahil'],
        ),
        Otel(
          ad: 'Bayır Diamond Hotel',
          fiyat: 800,
          puan: 4.0,
          aciklama: 'Aileler için uygun',
          resimUrl:
              'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/hotelier-images/a5/fc/faf145a3a2d29bd526e7e02a5a87e58d3c8c47937f1b5c4d1c57d48a1e32.jpeg',
          hizmetler: ['Otopark'],
        ),
      ],
      'Rize': [
        Otel(
          ad: 'Ricosta Otel',
          fiyat: 1600,
          puan: 4.7,
          aciklama: 'Deniz manzaralı otel',
          resimUrl:
              'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/partner-images/d4/60/f5f6e346f8f583499f917e682590182acceedaf2373c1f970cc5087133be.jpeg',
          hizmetler: [
            'Otopark',
            'Spor salonu',
            'Kahvaltı dahil',
            'Kapalı havuz',
          ],
        ),
        Otel(
          ad: 'Kaf Dağı Konak Hotel',
          fiyat: 1000,
          puan: 4.2,
          aciklama: 'Doğa içinde konaklama',
          resimUrl:
              'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/hotelier-images/0d/cc/61043df3fca0e12d4bd9aca0f2bbab282700d6f784c765b04ff0177e7a04.jpeg',
          hizmetler: ['Otopark', 'Kahvaltı dahil'],
        ),
        Otel(
          ad: 'Hotel Milano',
          fiyat: 850,
          puan: 4.0,
          aciklama: 'Uygun fiyatlı otel',
          resimUrl:
              'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/partner-images/bb/02/bf1f26aac9d22467ec2bb1c3794969641d2fa40f997119867e6e817673c5.jpeg',
          hizmetler: ['Otopark'],
        ),
        Otel(
          ad: 'Mori Sport Hotel',
          fiyat: 1400,
          puan: 4.5,
          aciklama: 'Deniz ve doğa manzaralı',
          resimUrl:
              'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/hotelier-images/aa/0f/5453edce0f542e0c00e2599554d9ea8ed32e3d044c461c6fbc335cea22a8.jpeg',
          hizmetler: ['Otopark', 'Spor salonu', 'Kahvaltı dahil'],
        ),
      ],

      'Kayseri': [
        Otel(
          ad: 'Radisson Blu Kayseri',
          fiyat: 1500,
          puan: 4.6,
          aciklama: 'Lüks şehir oteli',
          resimUrl:
              'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/partner-images/54/6f/75bda435a3b42998031af3a7e6095b963024901f3d31b423cf0c9f574753.jpeg',
          hizmetler: [
            'Otopark',
            'Spor salonu',
            'Kahvaltı dahil',
            'Kapalı havuz',
          ],
        ),
        Otel(
          ad: 'Wyndham Grand Hotel',
          fiyat: 1800,
          puan: 4.7,
          aciklama: 'Kayak tatili için uygun',
          resimUrl:
              'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/partner-images/94/59/a93945da39b9df4c2ea1ac0eeb638d6905180a1c02da2bd8dd061ff86973.jpeg',
          hizmetler: [
            'Otopark',
            'Spor salonu',
            'Kahvaltı dahil',
            'Kapalı havuz',
            'Her şey dahil',
          ],
        ),
        Otel(
          ad: 'Dedeman Kayseri',
          fiyat: 1000,
          puan: 4.2,
          aciklama: 'Merkezi konum',
          resimUrl:
              'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/hotelier-images/c9/d1/ec0a1870c9aa045d57bb1becfcf63430acd2b243539830a9b18b9a161961.jpeg',
          hizmetler: ['Otopark', 'Kahvaltı dahil', 'Şehir merkezine yakın'],
        ),
        Otel(
          ad: 'Novotel',
          fiyat: 800,
          puan: 4.0,
          aciklama: 'Ekonomik konaklama',
          resimUrl:
              'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/partner-images/7b/b7/38e8d9a93cf148b1ad9545115e04678e02a78e63e70c41bd67030f14379f.jpeg',
          hizmetler: ['Otopark'],
        ),
        Otel(
          ad: 'Four Mansions Hotel',
          fiyat: 900,
          puan: 4.1,
          aciklama: 'Şehir merkezinde otel',
          resimUrl:
              'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/hotelier-images/9c/36/3941524ce21d8e2ac25982cddf0d24a60e84e09dac48d50ae65d801e74ae.jpeg',
          hizmetler: ['Otopark', 'Kahvaltı dahil'],
        ),
      ],

      'Sivas': [
        Otel(
          ad: 'The Green Park Sivas',
          fiyat: 950,
          puan: 4.2,
          aciklama: 'Merkezi konaklama',
          resimUrl:
              'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/hotelier-images/81/d4/5a55fb1ee98ce6bdf7f5b7a1e4deb980e7158339ff1bf9b9f3b4e97943bb.jpeg',
          hizmetler: ['Otopark', 'Kahvaltı dahil', 'Şehir merkezine yakın'],
        ),
        Otel(
          ad: 'Ozkaya Otel',
          fiyat: 850,
          puan: 4.1,
          aciklama: 'Tarihi bölgelere yakın',
          resimUrl:
              'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/hotelier-images/f2/7a/d847a760c5672e501ff96a2815e65513c9119128627f944d393e308cf17c.jpeg',
          hizmetler: ['Otopark'],
        ),
        Otel(
          ad: 'Buruciye Hotel',
          fiyat: 700,
          puan: 4.0,
          aciklama: 'Uygun fiyatlı otel',
          resimUrl:
              'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/hotelier-images/ae/93/671030a36a9b59f295d07f393966529b146a411a91d63de58b6c523567cd.jpeg',
          hizmetler: ['Otopark'],
        ),
        Otel(
          ad: 'Malia',
          fiyat: 1200,
          puan: 4.4,
          aciklama: 'Termal konaklama',
          resimUrl:
              'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/partner-images/71/73/111ed196faed5c309a1c94b34f2515b1a4a51a30a93fe5ace32714f0303d.jpeg',
          hizmetler: ['Otopark', 'Kahvaltı dahil', 'Kapalı havuz'],
        ),
      ],

      'Afyonkarahisar': [
        Otel(
          ad: 'NG Afyon Wellness & Convention',
          fiyat: 1700,
          puan: 4.7,
          aciklama: 'Termal tatil oteli',
          resimUrl:
              'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/partner-images/e8/fb/0e8d6862e0a2920ad2d8acba5c3d45686304a3131b5220245c951b1a6b89.jpeg',
          hizmetler: [
            'Otopark',
            'Spor salonu',
            'Kahvaltı dahil',
            'Kapalı havuz',
          ],
        ),
        Otel(
          ad: 'Ikbal Thermal Hotel',
          fiyat: 2200,
          puan: 4.9,
          aciklama: 'Lüks spa oteli',
          resimUrl:
              'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/partner-images/a6/13/db60a6276c02b0e430e3e78e4250a416c7acd78e5b58fd8fdf32be7c3ee6.jpeg',
          hizmetler: [
            'Otopark',
            'Spor salonu',
            'Kahvaltı dahil',
            'Her şey dahil',
            'Kapalı havuz',
          ],
        ),
        Otel(
          ad: 'DoubleTree by Hilton Hotel',
          fiyat: 1100,
          puan: 4.3,
          aciklama: 'Merkezi konaklama',
          resimUrl:
              'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/partner-images/14/c9/9cdd3823d2c5789e942479a51f6e46ea139c4e709826327983c409ea1c6b.jpeg',
          hizmetler: ['Otopark', 'Kahvaltı dahil', 'Şehir merkezine yakın'],
        ),
        Otel(
          ad: 'Akrones Hotel',
          fiyat: 1300,
          puan: 4.5,
          aciklama: 'Aileler için termal otel',
          resimUrl:
              'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/hotelier-images/da/9a/2a55028ad3b8f7e02616607332cf041950a795aa2873c9bce7af6d78f269.jpeg',
          hizmetler: ['Otopark', 'Kahvaltı dahil', 'Kapalı havuz'],
        ),
        Otel(
          ad: 'Afyon Orucoglu Thermal Hotel',
          fiyat: 900,
          puan: 4.1,
          aciklama: 'Ekonomik konaklama',
          resimUrl:
              'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/partner-images/ba/14/2f366442633843e704cb97837e1ca01a3cb62da97b6bae23c6e9bebcf9b1.jpeg',
          hizmetler: ['Otopark'],
        ),
      ],

      'Gaziantep': [
        Otel(
          ad: 'Shimall Otel',
          fiyat: 1600,
          puan: 4.6,
          aciklama: 'Lüks şehir oteli',
          resimUrl:
              'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/hotelier-images/18/22/39daadb53f7a5d56a6863926e8e32b731941e97771e46876bc23bda7867a.jpeg',
          hizmetler: [
            'Otopark',
            'Spor salonu',
            'Kahvaltı dahil',
            'Kapalı havuz',
          ],
        ),
        Otel(
          ad: 'Divan Gaziantep',
          fiyat: 1200,
          puan: 4.3,
          aciklama: 'Merkezi konum',
          resimUrl:
              'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/hotelier-images/5e/c6/30cae524dd93283eed754f796691e7e9a5076e874427d957e760474839fa.jpeg',
          hizmetler: ['Otopark', 'Kahvaltı dahil', 'Şehir merkezine yakın'],
        ),
        Otel(
          ad: 'Yilmazoglu Park Hotel',
          fiyat: 1000,
          puan: 4.2,
          aciklama: 'Turistik alanlara yakın',
          resimUrl:
              'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/partner-images/a5/c2/cb8843640907f798ff389d9d257bfa28c079ae3d038124adbd5b8e75b199.jpeg',
          hizmetler: ['Otopark', 'Kahvaltı dahil'],
        ),
        Otel(
          ad: 'Taş Konak Hotel',
          fiyat: 1400,
          puan: 4.5,
          aciklama: 'Konforlu otel',
          resimUrl:
              'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/partner-images/2c/e0/a76b21240f7832cfed5dce83afe09820f6c5e185c6e010417e0ea5af1c9b.jpeg',
          hizmetler: ['Otopark', 'Kahvaltı dahil', 'Spor salonu'],
        ),
        Otel(
          ad: 'Hampton by Hilton Gaziantep',
          fiyat: 850,
          puan: 4.0,
          aciklama: 'Uygun fiyatlı otel',
          resimUrl:
              'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/partner-images/ad/54/c81f3645419cadeeac1e390ecf3af9e0781422cbe057894ec8fbcafcda31.jpeg',
          hizmetler: ['Otopark'],
        ),
      ],

      'Mardin': [
        Otel(
          ad: 'Raymar Hotels Mardin',
          fiyat: 1400,
          puan: 4.6,
          aciklama: 'Taş konak oteli',
          resimUrl:
              'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/partner-images/1d/da/f3b5cc5f87214e6d37e621b42577d26b25bdb19dad9cc3d98d6afedf6fd3.jpeg',
          hizmetler: ['Otopark', 'Kahvaltı dahil', 'Şehir merkezine yakın'],
        ),
        Otel(
          ad: 'Ankahan Konağı',
          fiyat: 1200,
          puan: 4.4,
          aciklama: 'Tarihi manzaralı otel',
          resimUrl:
              'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/hotelier-images/8c/71/6c030beafeaff65662eecdfb3e5b944c30cb7543ad67d77f1c3d2e5fa9ff.jpeg',
          hizmetler: ['Kahvaltı dahil'],
        ),
        Otel(
          ad: 'Falaylar Suit Otel',
          fiyat: 1000,
          puan: 4.2,
          aciklama: 'Şehir merkezinde konaklama',
          resimUrl:
              'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/partner-images/9a/3e/c9961fc3cf22f29189ef21e5a38156b5c0a91f58616cf5068e1d9b816336.jpeg',
          hizmetler: ['Otopark', 'Kahvaltı dahil'],
        ),
        Otel(
          ad: 'Ulubey Konağı',
          fiyat: 900,
          puan: 4.1,
          aciklama: 'Butik otel deneyimi',
          resimUrl:
              'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/partner-images/6a/00/79da754fb9a2fb6f9f3946a59f1fa9130a639c4b7917d88de35c3453dd3e.jpeg',
          hizmetler: ['Otopark'],
        ),
      ],
    };

    List<Otel> oteller = List.from(sehirOtelleri[widget.sehir] ?? []);

    if (secilenHizmetler.isNotEmpty) {
      oteller = oteller.where((otel) {
        return secilenHizmetler.every(
          (hizmet) => otel.hizmetler.contains(hizmet),
        );
      }).toList();
    }

    oteller.sort((a, b) {
      int maliyetA = ucsMaliyetHesapla(a);
      int maliyetB = ucsMaliyetHesapla(b);

      int sonuc = maliyetA.compareTo(maliyetB);

      if (sonuc != 0) {
        return sonuc;
      }

      return a.fiyat.compareTo(b.fiyat);
    });

    return oteller;
  }

  @override
  Widget build(BuildContext context) {
    List<Otel> oteller = otelListesiOlustur();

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
          Padding(
            padding: const EdgeInsets.all(12),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 0),

                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: hizmetSecenekleri.map((hizmet) {
                        final secili = secilenHizmetler.contains(hizmet);

                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              if (secili) {
                                secilenHizmetler.remove(hizmet);
                              } else {
                                secilenHizmetler.add(hizmet);
                              }
                            });
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 45,
                              vertical: 10,
                            ),
                            decoration: BoxDecoration(
                              color: secili
                                  ? const Color(
                                      0xFF0A1A44,
                                    ) // seçiliyse lacivert
                                  : Colors.grey.shade200,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              hizmet,
                              style: TextStyle(
                                color: secili ? Colors.white : Colors.black,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
            ),
          ),

          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: oteller.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, // yan yana 2 otel
                crossAxisSpacing: 40,
                mainAxisSpacing: 50,
                childAspectRatio: 1.3,
              ),
              itemBuilder: (context, index) {
                final otel = oteller[index];

                final toplamFiyat =
                    otel.fiyat * widget.odaSayisi * widget.gunSayisi;

                return OtelKarti(
                  ad: otel.ad,
                  fiyat: toplamFiyat,
                  puan: otel.puan,
                  aciklama: otel.aciklama,
                  resimUrl: otel.resimUrl,
                  onSec: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => OdaSecimEkrani(
                          otelAdi: otel.ad,
                          otelFiyati: otel.fiyat,
                          odaSayisi: widget.odaSayisi,
                          gunSayisi: widget.gunSayisi,
                          otelResimUrl: otel.resimUrl,
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
