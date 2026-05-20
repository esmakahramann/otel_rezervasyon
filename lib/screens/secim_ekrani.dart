import 'package:flutter/material.dart';
import '../models/otel.dart';
import '../widgets/otel_karti.dart';
import 'oda_secim_ekrani.dart';

class SecimEkrani extends StatefulWidget {
  final String sehir;
  final int odaSayisi;
  final int gunSayisi;
 

  const SecimEkrani({super.key, required this.sehir,required this.odaSayisi,required this.gunSayisi,});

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
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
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
  ];

  List<Otel> otelListesiOlustur() {
    int ucsMaliyetHesapla(Otel otel) {
  int maliyet = otel.fiyat;

  for (String hizmet in secilenHizmetler) {
    if (!otel.hizmetler.contains(hizmet)) {
      maliyet += 1000;
    }
  }
return maliyet;
}
    Map<String, List<Otel>> sehirOtelleri = {
      'İstanbul': [
        Otel(ad: 'Bosphorus Palace', fiyat: 1800, puan: 4.8, aciklama: 'Boğaz manzaralı lüks otel', resimUrl: 'https://dynamic-media-cdn.tripadvisor.com/media/photo-o/30/6b/b6/6b/caption.jpg?w=1200&h=-1&s=1', hizmetler: ['Otopark', 'Spor salonu', 'Kahvaltı dahil', 'Her şey dahil', 'Şehir merkezine yakın', 'Kapalı havuz', 'Havaalanına ulaşım servisi dahil']),
        Otel(ad: 'Taksim City Hotel', fiyat: 950, puan: 4.2, aciklama: 'Merkezi konum', resimUrl: 'https://dynamic-media-cdn.tripadvisor.com/media/photo-o/18/e8/da/d6/shimall-hotel-kongre.jpg?w=900&h=500&s=1', hizmetler: ['Otopark', 'Kahvaltı dahil', 'Her şey dahil', 'Şehir merkezine yakın', 'Kapalı havuz', 'Havaalanına ulaşım servisi dahil']),
        Otel(ad: 'Golden Horn Hotel', fiyat: 1200, puan: 4.5, aciklama: 'Haliç manzaralı', resimUrl: 'https://dynamic-media-cdn.tripadvisor.com/media/photo-o/0e/f1/d7/b0/fort-auwa-heritage-hotel.jpg?w=1200&h=-1&s=1', hizmetler: ['Otopark', 'Kahvaltı dahil', 'Her şey dahil', 'Şehir merkezine yakın', 'Kapalı havuz', 'Havaalanına ulaşım servisi dahil']),
        Otel(ad: 'Kadıköy Suit', fiyat: 800, puan: 4.1, aciklama: 'Uygun fiyatlı konaklama', resimUrl: 'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_267,q_40,w_400/hotelier-images/e4/6b/3fcd64e014f361967ec328cdffe3c6c46c953d2dd4cca338507c82da129c.jpeg', hizmetler: ['Otopark', 'Spor salonu', 'Kahvaltı dahil', 'Her şey dahil', 'Şehir merkezine yakın', 'Kapalı havuz', 'Havaalanına ulaşım servisi dahil']),
        Otel(ad: 'Sultanahmet Inn', fiyat: 1100, puan: 4.4, aciklama: 'Tarihi bölgeye yakın', resimUrl: 'https://media-cdn.tripadvisor.com/media/photo-s/1b/db/cb/76/levent-otel-dis-cephesi.jpg', hizmetler: [ 'Spor salonu', 'Kahvaltı dahil', 'Her şey dahil', 'Şehir merkezine yakın', 'Kapalı havuz', 'Havaalanına ulaşım servisi dahil']),
        Otel(ad: 'Marmara Deluxe', fiyat: 2000, puan: 4.9, aciklama: 'Deluxe hizmet', resimUrl: 'https://dynamic-media-cdn.tripadvisor.com/media/photo-o/1c/b7/69/50/spread-over-85-acres.jpg?w=1200&h=-1&s=1', hizmetler: ['Otopark', 'Spor salonu', 'Kahvaltı dahil', 'Her şey dahil', 'Şehir merkezine yakın', 'Kapalı havuz', 'Havaalanına ulaşım servisi dahil']),
        Otel(ad: 'Blue Mosque Hotel', fiyat: 1000, puan: 4.3, aciklama: 'Turistik bölge', resimUrl:'https://dynamic-media-cdn.tripadvisor.com/media/photo-o/16/33/85/08/akman-tzob-otel.jpg?w=900&h=500&s=1', hizmetler: ['Otopark', 'Spor salonu', 'Her şey dahil', 'Şehir merkezine yakın', 'Kapalı havuz', 'Havaalanına ulaşım servisi dahil']),
        Otel(ad: 'Asia Comfort', fiyat: 700, puan: 4.0, aciklama: 'Ekonomik otel', resimUrl: 'https://cf.bstatic.com/xdata/images/hotel/max1024x768/120612684.jpg?k=9b17d9e1fc91ff2bd76807740d836f1de812d982ee768574ae83b881a2cdd010&o=', hizmetler: ['Otopark', 'Spor salonu', 'Kahvaltı dahil', 'Şehir merkezine yakın', 'Kapalı havuz', 'Havaalanına ulaşım servisi dahil']),
      ],
      'Antalya': [
        Otel(ad: 'Sea Star Resort', fiyat: 1500, puan: 4.7, aciklama: 'Denize sıfır tatil', resimUrl: 'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_267,q_40,w_400/partner-images/19/8f/7ddc917fe3224883aa390381df0245cda0390012f32593f4c54d172178f2.jpeg', hizmetler: ['Otopark', 'Spor salonu', 'Kahvaltı dahil', 'Her şey dahil', 'Şehir merkezine yakın', 'Kapalı havuz', 'Havaalanına ulaşım servisi dahil']),
        Otel(ad: 'Lara Beach Hotel', fiyat: 1700, puan: 4.8, aciklama: 'Her şey dahil', resimUrl: 'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_267,q_40,w_400/hotelier-images/79/61/4833487e6b336355f83bf5fa3fe647969e0b331f35b7e5f87557c8352fed.jpeg', hizmetler: ['Otopark', 'Spor salonu', 'Kahvaltı dahil', 'Her şey dahil', 'Şehir merkezine yakın', 'Kapalı havuz', 'Havaalanına ulaşım servisi dahil']),
        Otel(ad: 'Kemer Garden', fiyat: 900, puan: 4.2, aciklama: 'Doğa içinde', resimUrl: 'https://cf.bstatic.com/xdata/images/hotel/max1024x768/662927317.jpg?k=03f18cbd5d2c08ef915fca536a95b4d5601ede051b8d0f86cbf999e2fce55d9b&o=', hizmetler: ['Otopark', 'Spor salonu', 'Kahvaltı dahil', 'Her şey dahil', 'Şehir merkezine yakın', 'Kapalı havuz', 'Havaalanına ulaşım servisi dahil']),
        Otel(ad: 'Side Palace', fiyat: 1300, puan: 4.5, aciklama: 'Aile oteli', resimUrl: 'https://media-cdn.holidaycheck.com/w_768,h_432,c_fill,q_auto,f_auto/ugc/images/28500840-b2ba-4904-a2db-55a542fcd8fc', hizmetler: ['Otopark', 'Spor salonu', 'Kahvaltı dahil', 'Her şey dahil', 'Şehir merkezine yakın', 'Kapalı havuz', 'Havaalanına ulaşım servisi dahil']),
        Otel(ad: 'Alanya Sun', fiyat: 850, puan: 4.1, aciklama: 'Ekonomik tatil', resimUrl: 'https://dynamic-media-cdn.tripadvisor.com/media/photo-o/11/af/59/8c/tilya-resort-hotel.jpg?w=1200&h=-1&s=1', hizmetler: ['Otopark', 'Spor salonu', 'Kahvaltı dahil', 'Her şey dahil', 'Şehir merkezine yakın', 'Kapalı havuz', 'Havaalanına ulaşım servisi dahil']),
        Otel(ad: 'Akdeniz Deluxe', fiyat: 2100, puan: 5.0, aciklama: 'Lüks resort', resimUrl: 'https://media-cdn.tripadvisor.com/media/photo-s/1a/43/c6/21/porto-bello-hotel-resort.jpg', hizmetler: ['Otopark', 'Spor salonu', 'Kahvaltı dahil', 'Her şey dahil', 'Şehir merkezine yakın', 'Kapalı havuz', 'Havaalanına ulaşım servisi dahil']),
        Otel(ad: 'Palm Hotel', fiyat: 1000, puan: 4.3, aciklama: 'Havuzlu otel', resimUrl: 'https://cdn2.setur.com.tr/image/hotel/large/asfiya-seaview-baner1_160411.jpg', hizmetler: ['Otopark', 'Spor salonu', 'Kahvaltı dahil', 'Her şey dahil', 'Şehir merkezine yakın', 'Kapalı havuz', 'Havaalanına ulaşım servisi dahil']),
        Otel(ad: 'Blue Coast', fiyat: 1200, puan: 4.4, aciklama: 'Sahil yakınında', resimUrl: 'https://media-cdn.tripadvisor.com/media/photo-s/2f/dd/1f/36/exterior-building.jpg', hizmetler: ['Otopark', 'Spor salonu', 'Kahvaltı dahil', 'Her şey dahil', 'Şehir merkezine yakın', 'Kapalı havuz', 'Havaalanına ulaşım servisi dahil']),
      ],
      'Ankara': [
        Otel(ad: 'Ankara HiltonSA', fiyat: 1600, puan: 4.6, aciklama: 'Merkezi konumda lüks otel', resimUrl: 'https://media-cdn.tripadvisor.com/media/photo-s/23/7f/2e/b5/ankara-alegria-business.jpg', hizmetler: ['Otopark', 'Spor salonu', 'Kahvaltı dahil', 'Her şey dahil', 'Şehir merkezine yakın', 'Kapalı havuz', 'Havaalanına ulaşım servisi dahil']),
        Otel(ad: 'Radisson Blu Ankara', fiyat: 1400, puan: 4.5, aciklama: 'Şehir merkezinde konforlu otel', resimUrl: 'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_267,q_40,w_400/hotelier-images/51/ed/eb15e060fdaea322bbf80be30d444a8655a7bedee4c122ef316b1ae5ce92.jpeg', hizmetler: ['Otopark', 'Spor salonu', 'Kahvaltı dahil', 'Her şey dahil', 'Şehir merkezine yakın', 'Kapalı havuz', 'Havaalanına ulaşım servisi dahil']),
        Otel(ad: 'Ramada Ankara', fiyat: 1200, puan: 4.3, aciklama: 'İş seyahatleri için uygun', resimUrl: 'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_267,q_40,w_400/hotelier-images/26/24/0137bdb7f853613573d53f7438d4fe01178aad0abb40b13c6a4d7943ca3f.jpeg', hizmetler: ['Otopark', 'Spor salonu', 'Kahvaltı dahil', 'Her şey dahil', 'Şehir merkezine yakın', 'Kapalı havuz', 'Havaalanına ulaşım servisi dahil']),
        Otel(ad: 'Ankara City Hotel', fiyat: 850, puan: 4.0, aciklama: 'Uygun fiyatlı şehir oteli', resimUrl: 'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_267,q_40,w_400/partner-images/ef/95/3776d94a73467d5e6ddeb3feaaee5aad8d1ad3ccfd5b7e9ccd4775618aba.jpeg', hizmetler: ['Otopark', 'Spor salonu', 'Kahvaltı dahil', 'Her şey dahil', 'Şehir merkezine yakın', 'Kapalı havuz', 'Havaalanına ulaşım servisi dahil']),
        Otel(ad: 'Kızılay Comfort', fiyat: 900, puan: 4.1, aciklama: 'Kızılay’a yakın konaklama', resimUrl: 'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_267,q_40,w_400/partner-images/95/7a/fee78e10797bb440cc2fbb019e6c8da755366882af913dfb6299107923de.jpeg', hizmetler: ['Otopark', 'Spor salonu', 'Kahvaltı dahil', 'Her şey dahil', 'Şehir merkezine yakın', 'Kapalı havuz', 'Havaalanına ulaşım servisi dahil']),
        Otel(ad: 'Başkent Palace', fiyat: 1800, puan: 4.7, aciklama: 'Lüks ve modern odalar', resimUrl: 'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_627,q_auto,w_1200/partner-images/64/a4/3b3c1761465c74f024dae319ccb1ccc13992865b9325a3940e14d7485c19.jpeg', hizmetler: ['Otopark', 'Spor salonu', 'Kahvaltı dahil', 'Her şey dahil', 'Şehir merkezine yakın', 'Kapalı havuz', 'Havaalanına ulaşım servisi dahil']),
      ],
      'İzmir': [
        Otel(ad: 'Swissotel İzmir', fiyat: 2100, puan: 4.9, aciklama: 'Denize yakın lüks otel', resimUrl: 'https://www.momondo.com.tr/kimg/ea/67/829cbda3-16308d44493.jpg', hizmetler: ['Otopark', 'Spor salonu', 'Kahvaltı dahil', 'Her şey dahil', 'Şehir merkezine yakın', 'Kapalı havuz', 'Havaalanına ulaşım servisi dahil']),
        Otel(ad: 'Ramada İzmir', fiyat: 1300, puan: 4.4, aciklama: 'Konforlu şehir oteli', resimUrl: 'https://cdn2.setur.com.tr/image/hotel/large/dsc-0394_160849.JPG', hizmetler: ['Otopark', 'Spor salonu', 'Kahvaltı dahil', 'Her şey dahil', 'Şehir merkezine yakın', 'Kapalı havuz', 'Havaalanına ulaşım servisi dahil']),
        Otel(ad: 'Kordon Hotel', fiyat: 1100, puan: 4.2, aciklama: 'Kordon’a yakın konum', resimUrl: 'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_267,q_40,w_400/partner-images/ea/c4/cc013a25f01f904d20736407e9ea4cf9d1e230171da07aa5e98b9a3ca972.jpeg', hizmetler: ['Otopark', 'Spor salonu', 'Kahvaltı dahil', 'Her şey dahil', 'Şehir merkezine yakın', 'Kapalı havuz', 'Havaalanına ulaşım servisi dahil']),
        Otel(ad: 'Alsancak Suit', fiyat: 950, puan: 4.1, aciklama: 'Merkezi ve uygun fiyatlı', resimUrl: 'https://cf.bstatic.com/xdata/images/hotel/max300/857462220.jpg?k=32929e6c37cfd333892fc572c7343096096e5fb23a07bee2fd21b4062fd7367b&o=', hizmetler: ['Otopark', 'Spor salonu', 'Kahvaltı dahil', 'Her şey dahil', 'Şehir merkezine yakın', 'Kapalı havuz', 'Havaalanına ulaşım servisi dahil']),
        Otel(ad: 'Ege Palace', fiyat: 1500, puan: 4.5, aciklama: 'Modern odalar', resimUrl: 'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_267,q_40,w_400/partner-images/29/df/f5815b96a478f47b4672d1cd90b19fb72fe21a418c996eea6fd04682ee38.jpeg', hizmetler: ['Otopark', 'Spor salonu', 'Kahvaltı dahil', 'Her şey dahil', 'Şehir merkezine yakın', 'Kapalı havuz', 'Havaalanına ulaşım servisi dahil']),
      ],
      'Muğla': [
        Otel(ad: 'Muğla Resort', fiyat: 2200, puan: 4.8, aciklama: 'Denize sıfır tatil oteli', resimUrl: 'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_267,q_40,w_400/partner-images/a7/b1/9cbdac7428f766681fa98e71668109fc4864d2e52454438a84efdb058c90.jpeg', hizmetler: ['Otopark', 'Spor salonu', 'Kahvaltı dahil', 'Her şey dahil', 'Şehir merkezine yakın', 'Kapalı havuz', 'Havaalanına ulaşım servisi dahil']),
        Otel(ad: 'Marmaris Blue Hotel', fiyat: 1700, puan: 4.5, aciklama: 'Sahil yakınında konaklama', resimUrl: 'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_267,q_40,w_400/partner-images/7f/86/d962e09ad9c8267a324a21c116274f1b075f5abf96fb94d88e5ab3ab445c.jpeg', hizmetler: ['Otopark', 'Spor salonu', 'Kahvaltı dahil', 'Her şey dahil', 'Şehir merkezine yakın', 'Kapalı havuz', 'Havaalanına ulaşım servisi dahil']),
        Otel(ad: 'Fethiye Garden', fiyat: 1400, puan: 4.3, aciklama: 'Doğa içinde huzurlu otel', resimUrl: 'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_267,q_40,w_400/partner-images/73/c8/82dfa95237a9cd18c7cf17e3b42329398203cac4ff60a024e038d51e2210.jpeg', hizmetler: ['Otopark', 'Spor salonu', 'Kahvaltı dahil', 'Her şey dahil', 'Şehir merkezine yakın', 'Kapalı havuz', 'Havaalanına ulaşım servisi dahil']),
        Otel(ad: 'Dalaman Airport Hotel', fiyat: 1000, puan: 4.0, aciklama: 'Havalimanına yakın', resimUrl: 'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_267,q_40,w_400/hotelier-images/33/3f/509996e328edfbde54fb79e03dfc4a4ff094846e37ab75baea924e129afb.jpeg', hizmetler: ['Otopark', 'Spor salonu', 'Kahvaltı dahil', 'Her şey dahil', 'Şehir merkezine yakın', 'Kapalı havuz', 'Havaalanına ulaşım servisi dahil']),
        Otel(ad: 'Akyaka Suit', fiyat: 1250, puan: 4.2, aciklama: 'Sessiz ve sakin konaklama', resimUrl: 'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_267,q_40,w_400/partner-images/43/aa/36b1bfa74aa2c01e482d518c57e4ebc92250a4fed0d2e84cc5a45efe81e4.jpeg', hizmetler: ['Otopark', 'Spor salonu', 'Kahvaltı dahil', 'Her şey dahil', 'Şehir merkezine yakın', 'Kapalı havuz', 'Havaalanına ulaşım servisi dahil']),
        Otel(ad: 'Muğla Deluxe', fiyat: 1900, puan: 4.6, aciklama: 'Lüks tatil hizmeti', resimUrl: 'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_267,q_40,w_400/partner-images/95/84/3df4e41cec01fe7876711964631a5a62ca13fe1224ffb3fac4a71b1cd5c3.jpeg', hizmetler: ['Otopark', 'Spor salonu', 'Kahvaltı dahil', 'Her şey dahil', 'Şehir merkezine yakın', 'Kapalı havuz', 'Havaalanına ulaşım servisi dahil']),
      ],
      'Nevşehir': [
        Otel(ad: 'Kapadokya Cave Hotel', fiyat: 1600, puan: 4.7, aciklama: 'Taş oda deneyimi', resimUrl: 'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_267,q_40,w_400/partner-images/64/bb/18c544cdfdfaecfdb28317226255c8f76662dc77b50365e8166a039a0cee.jpeg', hizmetler: ['Otopark', 'Spor salonu', 'Kahvaltı dahil', 'Her şey dahil', 'Şehir merkezine yakın', 'Kapalı havuz', 'Havaalanına ulaşım servisi dahil']),
        Otel(ad: 'Göreme Palace', fiyat: 1450, puan: 4.5, aciklama: 'Balon manzaralı otel', resimUrl: 'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_267,q_40,w_400/hotelier-images/83/fb/eca0e5f74519a720007d99872b8be3dbce0917e15c82477abf2f25c5e8df.jpeg', hizmetler: ['Otopark', 'Spor salonu', 'Kahvaltı dahil', 'Her şey dahil', 'Şehir merkezine yakın', 'Kapalı havuz', 'Havaalanına ulaşım servisi dahil']),
        Otel(ad: 'Ürgüp Stone Hotel', fiyat: 1200, puan: 4.3, aciklama: 'Tarihi taş konak', resimUrl: 'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_267,q_40,w_400/partner-images/0f/26/07282281c04502402f85239f9927ff2e911a32241ba57c5cc905a5d0f1f0.jpeg', hizmetler: ['Otopark', 'Spor salonu', 'Kahvaltı dahil', 'Her şey dahil', 'Şehir merkezine yakın', 'Kapalı havuz', 'Havaalanına ulaşım servisi dahil']),
        Otel(ad: 'Nevşehir Comfort', fiyat: 850, puan: 4.0, aciklama: 'Ekonomik konaklama', resimUrl: 'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_267,q_40,w_400/partner-images/64/18/0a811ad0af1ec61c14eb2de26db3168ac6d4369a1c2471b232d131ff8668.jpeg', hizmetler: ['Otopark', 'Spor salonu', 'Kahvaltı dahil', 'Her şey dahil', 'Şehir merkezine yakın', 'Kapalı havuz', 'Havaalanına ulaşım servisi dahil']),
      ],
      'Trabzon': [
        Otel(ad: 'Uzungöl Resort', fiyat: 1500, puan: 4.6, aciklama: 'Doğa manzaralı otel', resimUrl: 'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_627,q_auto,w_1200/partner-images/d1/98/6758263df75683c145f954a9da3c733a369b15d6c10efcb19eb3f6b0e515.jpeg', hizmetler: ['Otopark', 'Spor salonu', 'Kahvaltı dahil', 'Her şey dahil', 'Şehir merkezine yakın', 'Kapalı havuz', 'Havaalanına ulaşım servisi dahil']),
        Otel(ad: 'Trabzon Ramada', fiyat: 1300, puan: 4.4, aciklama: 'Konforlu şehir oteli', resimUrl: 'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_267,q_40,w_400/partner-images/2e/3b/b6cfe44e33cd46c5bb5e2bf892efcf73f05a9b3925625ae6ba18e35bfb88.jpeg', hizmetler: ['Otopark', 'Spor salonu', 'Kahvaltı dahil', 'Her şey dahil', 'Şehir merkezine yakın', 'Kapalı havuz', 'Havaalanına ulaşım servisi dahil']),
        Otel(ad: 'Karadeniz Palace', fiyat: 1100, puan: 4.2, aciklama: 'Deniz manzaralı', resimUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQLhjOFMqW9Sn9QQ0G88Ima3A0B_S1X5LeIEA&s', hizmetler: ['Otopark', 'Spor salonu', 'Kahvaltı dahil', 'Her şey dahil', 'Şehir merkezine yakın', 'Kapalı havuz', 'Havaalanına ulaşım servisi dahil']),
        Otel(ad: 'Sümela Hotel', fiyat: 900, puan: 4.0, aciklama: 'Uygun fiyatlı otel', resimUrl: 'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_267,q_40,w_400/partner-images/e8/fe/b1107e1c40816bca8687db7df000d932d9ab6fb748ab6ca2a3cd48db109a.jpeg', hizmetler: ['Otopark', 'Spor salonu', 'Kahvaltı dahil', 'Her şey dahil', 'Şehir merkezine yakın', 'Kapalı havuz', 'Havaalanına ulaşım servisi dahil']),
        Otel(ad: 'Yeşil Vadi Otel', fiyat: 1000, puan: 4.1, aciklama: 'Doğa içinde konaklama', resimUrl: 'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_267,q_40,w_400/hotelier-images/4d/f3/e5cc60a0dbbde58a8cfc1c32a821769e53e700fa1043a941394f313a3f40.jpeg', hizmetler: ['Otopark', 'Spor salonu', 'Kahvaltı dahil', 'Her şey dahil', 'Şehir merkezine yakın', 'Kapalı havuz', 'Havaalanına ulaşım servisi dahil']),
      ],
      'Bursa': [
        Otel(ad: 'Bursa Hilton', fiyat: 1700, puan: 4.6, aciklama: 'Lüks şehir oteli', resimUrl: 'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_267,q_40,w_400/partner-images/cc/05/a01157b37eb9272b822caa9835f55586a3677ec1b9f1f22511caacd5afe8.jpeg', hizmetler: ['Otopark', 'Spor salonu', 'Kahvaltı dahil', 'Her şey dahil', 'Şehir merkezine yakın', 'Kapalı havuz', 'Havaalanına ulaşım servisi dahil']),
        Otel(ad: 'Uludağ Mountain Hotel', fiyat: 2000, puan: 4.8, aciklama: 'Kayak tatili için uygun', resimUrl: 'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_267,q_40,w_400/hotelier-images/38/b4/d31b20802005f23d4b3ae1b25149d1c1a123613a94cf9b92949dff45aa1d.jpeg', hizmetler: ['Otopark', 'Spor salonu', 'Kahvaltı dahil', 'Her şey dahil', 'Şehir merkezine yakın', 'Kapalı havuz', 'Havaalanına ulaşım servisi dahil']),
        Otel(ad: 'Osmangazi Suit', fiyat: 850, puan: 4.0, aciklama: 'Merkezi konaklama', resimUrl: 'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_267,q_40,w_400/partner-images/b0/dc/76d6028fe2382c0d0f47a35097b20929d072b51f9380d3a74b7a1613d28f.jpeg', hizmetler: ['Otopark', 'Spor salonu', 'Kahvaltı dahil', 'Her şey dahil', 'Şehir merkezine yakın', 'Kapalı havuz', 'Havaalanına ulaşım servisi dahil']),
        Otel(ad: 'Green Bursa Hotel', fiyat: 1000, puan: 4.2, aciklama: 'Doğa dostu otel', resimUrl: 'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_267,q_40,w_400/hotelier-images/c3/1b/66229cc43d968f269c87075b4121b80302778bfc2de149b7db6747bcb19a.jpeg', hizmetler: ['Otopark', 'Spor salonu', 'Kahvaltı dahil', 'Her şey dahil', 'Şehir merkezine yakın', 'Kapalı havuz', 'Havaalanına ulaşım servisi dahil']),
      ],
     'Van': [
        Otel(ad: 'Double Tree By Hilton Otel Van', fiyat: 1100, puan: 4.4, aciklama: 'Göl manzaralı otel', resimUrl: 'https://dynamic-media-cdn.tripadvisor.com/media/photo-o/0a/d7/f0/b7/night-view.jpg?w=900&h=500&s=1', hizmetler: ['Otopark', 'Spor salonu', 'Kahvaltı dahil', 'Her şey dahil', 'Şehir merkezine yakın', 'Kapalı havuz', 'Havaalanına ulaşım servisi dahil']),
        Otel(ad: 'Dedeman Van Resort Hotel', fiyat: 1500, puan: 4.6, aciklama: 'Lüks şehir oteli', resimUrl: 'https://images.unsplash.com/photo-1551882547-ff40c63fe5fa?q=80&w=1200', hizmetler: ['Otopark', 'Spor salonu', 'Kahvaltı dahil', 'Her şey dahil', 'Şehir merkezine yakın', 'Kapalı havuz', 'Havaalanına ulaşım servisi dahil']),
        Otel(ad: 'Ramada by Wyndham Van', fiyat: 950, puan: 4.1, aciklama: 'Turistik bölgelere yakın', resimUrl: 'https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?q=80&w=1200', hizmetler: ['Otopark', 'Spor salonu', 'Kahvaltı dahil', 'Her şey dahil', 'Şehir merkezine yakın', 'Kapalı havuz', 'Havaalanına ulaşım servisi dahil']),
        Otel(ad: 'The Conforium Hotel Van', fiyat: 750, puan: 4.0, aciklama: 'Ekonomik konaklama', resimUrl: 'https://images.unsplash.com/photo-1566073771259-6a8506099945?q=80&w=1200', hizmetler: ['Otopark', 'Spor salonu', 'Kahvaltı dahil', 'Her şey dahil', 'Şehir merkezine yakın', 'Kapalı havuz', 'Havaalanına ulaşım servisi dahil']),
      ],
      'Konya': [
        Otel(ad: 'Konya Dedeman', fiyat: 1400, puan: 4.5, aciklama: 'Modern şehir oteli', resimUrl: 'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/partner-images/84/d5/f4c82ae22939a87f5669014edb3a1760d498faba8459a3cd51357439a7db.jpeg', hizmetler: ['Otopark', 'Spor salonu', 'Kahvaltı dahil', 'Her şey dahil', 'Şehir merkezine yakın', 'Kapalı havuz', 'Havaalanına ulaşım servisi dahil']),
        Otel(ad: 'Hilton Garden Inn', fiyat: 1100, puan: 4.3, aciklama: 'Merkezi konum', resimUrl: 'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/hotelier-images/c4/66/12ba275301549195e1c22db368f5ff65a425c88354eed1b6a4f1445840de.jpeg', hizmetler: ['Otopark', 'Spor salonu', 'Kahvaltı dahil', 'Her şey dahil', 'Şehir merkezine yakın', 'Kapalı havuz', 'Havaalanına ulaşım servisi dahil']),
        Otel(ad: 'Dündar', fiyat: 900, puan: 4.1, aciklama: 'Uygun fiyatlı otel', resimUrl: 'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/partner-images/71/ea/d70cf22e86f72fa652356f3095bcce77673aaeb91a8687f4079dc27a64e7.jpeg', hizmetler: ['Otopark', 'Spor salonu', 'Kahvaltı dahil', 'Her şey dahil', 'Şehir merkezine yakın', 'Kapalı havuz', 'Havaalanına ulaşım servisi dahil']),
        Otel(ad: 'Konya Ramada', fiyat: 1300, puan: 4.4, aciklama: 'Konforlu konaklama', resimUrl: 'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/partner-images/62/e2/30329b487daf21b27e1164138a36c2dde70582116e4278e1103fa3fc042f.jpeg', hizmetler: ['Otopark', 'Spor salonu', 'Kahvaltı dahil', 'Her şey dahil', 'Şehir merkezine yakın', 'Kapalı havuz', 'Havaalanına ulaşım servisi dahil']),
        Otel(ad: 'Bayır Diamond Hotel', fiyat: 800, puan: 4.0, aciklama: 'Aileler için uygun', resimUrl: 'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/hotelier-images/a5/fc/faf145a3a2d29bd526e7e02a5a87e58d3c8c47937f1b5c4d1c57d48a1e32.jpeg', hizmetler: ['Otopark', 'Spor salonu', 'Kahvaltı dahil', 'Her şey dahil', 'Şehir merkezine yakın', 'Kapalı havuz', 'Havaalanına ulaşım servisi dahil']),
      ],
      'Rize': [
        Otel(ad: 'Ricosta Otel', fiyat: 1600, puan: 4.7, aciklama: 'Yayla manzaralı otel', resimUrl: 'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/partner-images/d4/60/f5f6e346f8f583499f917e682590182acceedaf2373c1f970cc5087133be.jpeg', hizmetler: ['Otopark', 'Spor salonu', 'Kahvaltı dahil', 'Her şey dahil', 'Şehir merkezine yakın', 'Kapalı havuz', 'Havaalanına ulaşım servisi dahil']),
        Otel(ad: 'Kaf Dağı Konak Hotel', fiyat: 1000, puan: 4.2, aciklama: 'Doğa içinde konaklama', resimUrl: 'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/hotelier-images/0d/cc/61043df3fca0e12d4bd9aca0f2bbab282700d6f784c765b04ff0177e7a04.jpeg', hizmetler: ['Otopark', 'Spor salonu', 'Kahvaltı dahil', 'Her şey dahil', 'Şehir merkezine yakın', 'Kapalı havuz', 'Havaalanına ulaşım servisi dahil']),
        Otel(ad: 'Hotel Milano', fiyat: 850, puan: 4.0, aciklama: 'Uygun fiyatlı otel', resimUrl: 'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/partner-images/bb/02/bf1f26aac9d22467ec2bb1c3794969641d2fa40f997119867e6e817673c5.jpeg', hizmetler: ['Otopark', 'Spor salonu', 'Kahvaltı dahil', 'Her şey dahil', 'Şehir merkezine yakın', 'Kapalı havuz', 'Havaalanına ulaşım servisi dahil']),
        Otel(ad: 'Mori Sport Hotel', fiyat: 1400, puan: 4.5, aciklama: 'Deniz ve doğa manzaralı', resimUrl: 'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/hotelier-images/aa/0f/5453edce0f542e0c00e2599554d9ea8ed32e3d044c461c6fbc335cea22a8.jpeg', hizmetler: ['Otopark', 'Spor salonu', 'Kahvaltı dahil', 'Her şey dahil', 'Şehir merkezine yakın', 'Kapalı havuz', 'Havaalanına ulaşım servisi dahil']),
      ],
      'Kayseri': [
        Otel(ad: 'Radisson Blu Kayseri', fiyat: 1500, puan: 4.6, aciklama: 'Lüks şehir oteli', resimUrl: 'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/partner-images/54/6f/75bda435a3b42998031af3a7e6095b963024901f3d31b423cf0c9f574753.jpeg', hizmetler: ['Otopark', 'Spor salonu', 'Kahvaltı dahil', 'Her şey dahil', 'Şehir merkezine yakın', 'Kapalı havuz', 'Havaalanına ulaşım servisi dahil']),
        Otel(ad: 'Wyndham Grand Hotel', fiyat: 1800, puan: 4.7, aciklama: 'Kayak tatili için uygun', resimUrl: 'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/partner-images/94/59/a93945da39b9df4c2ea1ac0eeb638d6905180a1c02da2bd8dd061ff86973.jpeg', hizmetler: ['Otopark', 'Spor salonu', 'Kahvaltı dahil', 'Her şey dahil', 'Şehir merkezine yakın', 'Kapalı havuz', 'Havaalanına ulaşım servisi dahil']),
        Otel(ad: 'Dedeman Kayseri', fiyat: 1000, puan: 4.2, aciklama: 'Merkezi konum', resimUrl: 'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/hotelier-images/c9/d1/ec0a1870c9aa045d57bb1becfcf63430acd2b243539830a9b18b9a161961.jpeg', hizmetler: ['Otopark', 'Spor salonu', 'Kahvaltı dahil', 'Her şey dahil', 'Şehir merkezine yakın', 'Kapalı havuz', 'Havaalanına ulaşım servisi dahil']),
        Otel(ad: 'Novotel', fiyat: 800, puan: 4.0, aciklama: 'Ekonomik konaklama', resimUrl: 'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/partner-images/7b/b7/38e8d9a93cf148b1ad9545115e04678e02a78e63e70c41bd67030f14379f.jpeg', hizmetler: ['Otopark', 'Spor salonu', 'Kahvaltı dahil', 'Her şey dahil', 'Şehir merkezine yakın', 'Kapalı havuz', 'Havaalanına ulaşım servisi dahil']),
        Otel(ad: 'Four Mansions Hotel', fiyat: 900, puan: 4.1, aciklama: 'Şehir merkezinde otel', resimUrl: 'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/hotelier-images/9c/36/3941524ce21d8e2ac25982cddf0d24a60e84e09dac48d50ae65d801e74ae.jpeg', hizmetler: ['Otopark', 'Spor salonu', 'Kahvaltı dahil', 'Her şey dahil', 'Şehir merkezine yakın', 'Kapalı havuz', 'Havaalanına ulaşım servisi dahil']),
      ],
      'Sivas': [
        Otel(ad: 'The Green Park Sivas', fiyat: 950, puan: 4.2, aciklama: 'Merkezi konaklama', resimUrl: 'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/hotelier-images/81/d4/5a55fb1ee98ce6bdf7f5b7a1e4deb980e7158339ff1bf9b9f3b4e97943bb.jpeg', hizmetler: ['Otopark', 'Spor salonu', 'Kahvaltı dahil', 'Her şey dahil', 'Şehir merkezine yakın', 'Kapalı havuz', 'Havaalanına ulaşım servisi dahil']),
        Otel(ad: 'Ozkaya Otel', fiyat: 850, puan: 4.1, aciklama: 'Tarihi bölgelere yakın', resimUrl: 'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/hotelier-images/f2/7a/d847a760c5672e501ff96a2815e65513c9119128627f944d393e308cf17c.jpeg', hizmetler: ['Otopark', 'Spor salonu', 'Kahvaltı dahil', 'Her şey dahil', 'Şehir merkezine yakın', 'Kapalı havuz', 'Havaalanına ulaşım servisi dahil']),
        Otel(ad: 'Buruciye Hotel', fiyat: 700, puan: 4.0, aciklama: 'Uygun fiyatlı otel', resimUrl: 'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/hotelier-images/ae/93/671030a36a9b59f295d07f393966529b146a411a91d63de58b6c523567cd.jpeg', hizmetler: ['Otopark', 'Spor salonu', 'Kahvaltı dahil', 'Her şey dahil', 'Şehir merkezine yakın', 'Kapalı havuz', 'Havaalanına ulaşım servisi dahil']),
        Otel(ad: 'Malia', fiyat: 1200, puan: 4.4, aciklama: 'Termal konaklama', resimUrl: 'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/partner-images/71/73/111ed196faed5c309a1c94b34f2515b1a4a51a30a93fe5ace32714f0303d.jpeg', hizmetler: ['Otopark', 'Spor salonu', 'Kahvaltı dahil', 'Her şey dahil', 'Şehir merkezine yakın', 'Kapalı havuz', 'Havaalanına ulaşım servisi dahil']),
      ],
      'Afyonkarahisar': [
        Otel(ad: 'NG Afyon Wellness & Convention', fiyat: 1700, puan: 4.7, aciklama: 'Termal tatil oteli', resimUrl: 'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/partner-images/e8/fb/0e8d6862e0a2920ad2d8acba5c3d45686304a3131b5220245c951b1a6b89.jpeg', hizmetler: ['Otopark', 'Spor salonu', 'Kahvaltı dahil', 'Her şey dahil', 'Şehir merkezine yakın', 'Kapalı havuz', 'Havaalanına ulaşım servisi dahil']),
        Otel(ad: 'Ikbal Thermal Hotel', fiyat: 2200, puan: 4.9, aciklama: 'Lüks spa oteli', resimUrl: 'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/partner-images/a6/13/db60a6276c02b0e430e3e78e4250a416c7acd78e5b58fd8fdf32be7c3ee6.jpeg', hizmetler: ['Otopark', 'Spor salonu', 'Kahvaltı dahil', 'Her şey dahil', 'Şehir merkezine yakın', 'Kapalı havuz', 'Havaalanına ulaşım servisi dahil']),
        Otel(ad: 'DoubleTree by Hilton Hotel', fiyat: 1100, puan: 4.3, aciklama: 'Merkezi konaklama', resimUrl: 'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/partner-images/14/c9/9cdd3823d2c5789e942479a51f6e46ea139c4e709826327983c409ea1c6b.jpeg', hizmetler: ['Otopark', 'Spor salonu', 'Kahvaltı dahil', 'Her şey dahil', 'Şehir merkezine yakın', 'Kapalı havuz', 'Havaalanına ulaşım servisi dahil']),
        Otel(ad: 'Akrones Hotel', fiyat: 1300, puan: 4.5, aciklama: 'Aileler için termal otel', resimUrl: 'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/hotelier-images/da/9a/2a55028ad3b8f7e02616607332cf041950a795aa2873c9bce7af6d78f269.jpeg', hizmetler: ['Otopark', 'Spor salonu', 'Kahvaltı dahil', 'Her şey dahil', 'Şehir merkezine yakın', 'Kapalı havuz', 'Havaalanına ulaşım servisi dahil']),
        Otel(ad: 'Afyon Orucoglu Thermal Hotel', fiyat: 900, puan: 4.1, aciklama: 'Ekonomik konaklama', resimUrl: 'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/partner-images/ba/14/2f366442633843e704cb97837e1ca01a3cb62da97b6bae23c6e9bebcf9b1.jpeg', hizmetler: ['Otopark', 'Spor salonu', 'Kahvaltı dahil', 'Her şey dahil', 'Şehir merkezine yakın', 'Kapalı havuz', 'Havaalanına ulaşım servisi dahil']),
      ],
      'Gaziantep': [
        Otel(ad: 'Shimall Otel', fiyat: 1600, puan: 4.6, aciklama: 'Lüks şehir oteli', resimUrl: 'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/hotelier-images/18/22/39daadb53f7a5d56a6863926e8e32b731941e97771e46876bc23bda7867a.jpeg', hizmetler: ['Otopark', 'Spor salonu', 'Kahvaltı dahil', 'Her şey dahil', 'Şehir merkezine yakın', 'Kapalı havuz', 'Havaalanına ulaşım servisi dahil']),
        Otel(ad: 'Divan Gaziantep', fiyat: 1200, puan: 4.3, aciklama: 'Merkezi konum', resimUrl: 'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/hotelier-images/5e/c6/30cae524dd93283eed754f796691e7e9a5076e874427d957e760474839fa.jpeg', hizmetler: ['Otopark', 'Spor salonu', 'Kahvaltı dahil', 'Her şey dahil', 'Şehir merkezine yakın', 'Kapalı havuz', 'Havaalanına ulaşım servisi dahil']),
        Otel(ad: 'Yilmazoglu Park Hotel', fiyat: 1000, puan: 4.2, aciklama: 'Turistik alanlara yakın', resimUrl: 'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/partner-images/a5/c2/cb8843640907f798ff389d9d257bfa28c079ae3d038124adbd5b8e75b199.jpeg', hizmetler: ['Otopark', 'Spor salonu', 'Kahvaltı dahil', 'Her şey dahil', 'Şehir merkezine yakın', 'Kapalı havuz', 'Havaalanına ulaşım servisi dahil']),
        Otel(ad: 'Taş Konak Hotel', fiyat: 1400, puan: 4.5, aciklama: 'Konforlu otel', resimUrl: 'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/partner-images/2c/e0/a76b21240f7832cfed5dce83afe09820f6c5e185c6e010417e0ea5af1c9b.jpeg', hizmetler: ['Otopark', 'Spor salonu', 'Kahvaltı dahil', 'Her şey dahil', 'Şehir merkezine yakın', 'Kapalı havuz', 'Havaalanına ulaşım servisi dahil']),
        Otel(ad: 'Hampton by Hilton Gaziantep', fiyat: 850, puan: 4.0, aciklama: 'Uygun fiyatlı otel', resimUrl: 'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/partner-images/ad/54/c81f3645419cadeeac1e390ecf3af9e0781422cbe057894ec8fbcafcda31.jpeg', hizmetler: ['Otopark', 'Spor salonu', 'Kahvaltı dahil', 'Her şey dahil', 'Şehir merkezine yakın', 'Kapalı havuz', 'Havaalanına ulaşım servisi dahil']),
      ],
      'Mardin': [
        Otel(ad: 'Raymar Hotels Mardin', fiyat: 1400, puan: 4.6, aciklama: 'Taş konak oteli', resimUrl: 'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/partner-images/1d/da/f3b5cc5f87214e6d37e621b42577d26b25bdb19dad9cc3d98d6afedf6fd3.jpeg', hizmetler: ['Otopark', 'Spor salonu', 'Kahvaltı dahil', 'Her şey dahil', 'Şehir merkezine yakın', 'Kapalı havuz', 'Havaalanına ulaşım servisi dahil']),
        Otel(ad: 'Ankahan Konağı', fiyat: 1200, puan: 4.4, aciklama: 'Tarihi manzaralı otel', resimUrl: 'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/hotelier-images/8c/71/6c030beafeaff65662eecdfb3e5b944c30cb7543ad67d77f1c3d2e5fa9ff.jpeg', hizmetler: ['Otopark', 'Spor salonu', 'Kahvaltı dahil', 'Her şey dahil', 'Şehir merkezine yakın', 'Kapalı havuz', 'Havaalanına ulaşım servisi dahil']),
        Otel(ad: 'Falaylar Suit Otel', fiyat: 1000, puan: 4.2, aciklama: 'Şehir merkezinde konaklama', resimUrl: 'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/partner-images/9a/3e/c9961fc3cf22f29189ef21e5a38156b5c0a91f58616cf5068e1d9b816336.jpeg', hizmetler: ['Otopark', 'Spor salonu', 'Kahvaltı dahil', 'Her şey dahil', 'Şehir merkezine yakın', 'Kapalı havuz', 'Havaalanına ulaşım servisi dahil']),
        Otel(ad: 'Ulubey Konağı', fiyat: 900, puan: 4.1, aciklama: 'Butik otel deneyimi', resimUrl: 'https://imgcy.trivago.com/c_fill,d_dummy.jpeg,e_sharpen:60,f_auto,h_534,q_40,w_800/partner-images/6a/00/79da754fb9a2fb6f9f3946a59f1fa9130a639c4b7917d88de35c3453dd3e.jpeg', hizmetler: ['Otopark', 'Spor salonu', 'Kahvaltı dahil', 'Her şey dahil', 'Şehir merkezine yakın', 'Kapalı havuz', 'Havaalanına ulaşım servisi dahil']),
      ],
    };

    List<Otel> oteller = sehirOtelleri[widget.sehir] ?? [];

   
   oteller.sort((a, b) {
  int maliyetA = ucsMaliyetHesapla(a);
  int maliyetB = ucsMaliyetHesapla(b);

  return maliyetA.compareTo(maliyetB);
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
        Image.asset(
          'assets/images/logo2.jpg',
          height: 65,
        ),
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
                      horizontal: 45, vertical: 10),
                  decoration: BoxDecoration(
                    color: secili
                        ? const Color(0xFF0A1A44) // seçiliyse lacivert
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