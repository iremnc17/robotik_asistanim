import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'detay_sayfasi.dart';
import 'rapor_sayfasi.dart';

class AnaSayfa extends StatefulWidget {
  final String kullaniciAdi;

  AnaSayfa({required this.kullaniciAdi});

  @override
  _AnaSayfaState createState() => _AnaSayfaState();
}

class _AnaSayfaState extends State<AnaSayfa> {
  final List<String> sliderResimleri = [
    'assets/slider_1.png',
    'assets/slider_2.png',
    'assets/slider_3.png',
  ];
  final List<Map<String, String>> parcalar = [
    {
      "ad": "Arduino Uno R3 (ATmega328P)","resim": "assets/arduino_uno_r3.png",
      "tur": "Mikrodenetleyici / Ana Kontrol Ünitesi",
      "bilgi": "Arduino Uno, 8-bitlik bir mikrodenetleyici kartıdır. İçerisinde ATmega328P işlemcisini barındırır. 16 MHz saat hızıyla çalışır. Kart üzerinde 14 adet dijital giriş/çıkış pini bulunur ve bunların 6 tanesi PWM (Sinyal Genişlik Modülasyonu) çıkışı olarak motor hız kontrolü için kullanılabilir. Ayrıca 6 adet analog giriş pini ile sensörlerden gelen voltaj değerlerini okuyabilir. 32 KB Flash belleğe sahiptir ve 2 KB SRAM içerir. USB üzerinden veya 7-12V arası harici bir güç kaynağı ile beslenebilir.",
      "kullanim": "Otonom robotlardan akıllı tarım sistemlerine kadar her türlü elektronik projenin yönetim merkezidir. Yazılımın (kodun) donanıma komut verdiği ana köprüdür.",
      "protokol": "UART, I2C, SPI",
      "protokol_aciklama": "Bilgisayar ile USB üzerinden UART (Seri Haberleşme) protokolünü kullanarak konuşur. Diğer modüllerle I2C (iki kablolu adresleme) veya SPI (yüksek hızlı veri aktarımı) ile haberleşebilir. Siber güvenlik açısından en büyük açığı, fiziksel erişim sağlandığında kilit bitleri (lock bits) ayarlanmamışsa içindeki kodun kolayca dışarı çekilebilmesidir.",
      "pin_yapisi": "0-13 Dijital Pinler, A0-A5 Analog Girişler, ICSP Başlığı, VIN ve GND Güç Pinleri.",
    },
    {
      "ad": "HC-SR04 Ultrasonik Sensör","resim": "assets/hc_sr4.png",
      "tur": "Giriş / Ses Dalgalı Mesafe Sensörü",
      "bilgi": "40.000 Hz frekansında ultrasonik ses dalgaları yayarak çalışır. Modül üzerinde bir verici (T) ve bir alıcı (R) bulunur. Vericiden çıkan ses dalgası bir engele çarpıp geri döndüğünde alıcı tarafından yakalanır. Sesin gidiş ve dönüş süresi mikrodenetleyici tarafından ölçülerek aradaki mesafe cm cinsinden hesaplanır. 2 cm ile 400 cm arasında ölçüm yapabilir ve yaklaşık 3 mm hassasiyete sahiptir. 15 derecelik bir görme açısı vardır.",
      "kullanim": "Engel algılayan robotlar, sıvı seviye ölçerleri, temassız anahtarlar ve akıllı çöp kovası projeleri.",
      "protokol": "Dijital Pulse (Zamanlama)",
      "protokol_aciklama": "Trig pinine 10 mikrosaniyelik bir sinyal gönderilerek tetiklenir. Echo pini üzerinden dönen sinyal süresi ölçülür. Mesafe = (Süre/2) * 0.0343 formülüyle bulunur. Siber güvenlikte, ultrasonik parazit yapıcı cihazlarla (Jammer) sensörün 'sağırlaştırılması' veya yanlış veri üretmesi sağlanabilir.",
      "pin_yapisi": "VCC (5V), Trig (Tetikleme), Echo (Yankı), GND (Toprak).",
    },
    {
      "ad": "ESP8266 Wi-Fi Modülü (NodeMCU)","resim": "assets/esp8266.png",
      "tur": "Haberleşme / Kablosuz IoT Çözümü",
      "bilgi": "Düşük maliyetli, üzerinde TCP/IP yığını bulunan bir Wi-Fi çipidir. 80 MHz saat hızında çalışır ve 4 MB'a kadar flash bekek desteği sunar. Sadece bir haberleşme modülü değil, kendi başına bir mikrodenetleyici gibi programlanabilir. IEEE 802.11 b/g/n standartlarını destekler. 3.3V ile çalışır, bu yüzden Arduino (5V) ile kullanılırken voltaj bölücü dirençler kullanılması kritiktir.",
      "kullanim": "Cihazların internete bağlanması (IoT), uzaktan sunucu kontrolü, hava durumu istasyonları ve web sunucu uygulamaları.",
      "protokol": "Wi-Fi, UART, TCP/IP",
      "protokol_aciklama": "UART üzerinden AT komutları ile kontrol edilir. Siber güvenlikte en riskli bileşendir; şifrelenmemiş HTTP trafiği üzerinden veri sızdırabilir veya 'Deauthentication' saldırılarıyla bağlantısı kesilebilir.",
      "pin_yapisi": "3.3V Besleme, TX/RX Seri Portlar, GPIO Girişleri.",
    },
    {
      "ad": "PIR Hareket Sensörü (HC-SR501)","resim": "assets/pir_hareketsensoru.png",
      "tur": "Giriş / Pasif Kızılötesi Sensör",
      "bilgi": "Canlıların yaydığı kızılötesi dalgaları algılayarak hareket tespiti yapar. Üzerindeki fresnel mercek sayesinde geniş bir açıyı tarar. İki potansiyometre ile hassasiyet ve gecikme süresi ayarlanabilir. 3-7 metre menzile sahiptir. Dijital çıkış verir (Hareket varsa HIGH, yoksa LOW).",
      "kullanim": "Güvenlik sistemleri, otomatik aydınlatma ve akıllı ev projelerinde temel bileşendir.",
      "protokol": "Dijital Giriş (GPIO)",
      "protokol_aciklama": "Sadece var/yok mantığıyla çalıştığı için siber güvenlikte 'yanıltıcı sinyal' (spoofing) saldırılarına açıktır.",
      "pin_yapisi": "VCC, OUT, GND.",
    },
    {
      "ad": "Micro:bit v2","resim": "assets/microbitv2.png",
      "tur": "Eğitim Odaklı Mikrodenetleyici",
      "bilgi": "BBC tarafından geliştirilen, üzerinde 5x5 LED matrisi, iki programlanabilir buton, pusula, ivmeölçer, Bluetooth ve mikrofon bulunan gelişmiş bir karttır. nRF52833 işlemci kullanır. Hem blok tabanlı hem de Python/C++ ile programlanabilir.",
      "kullanim": "STEM eğitimi, giyilebilir teknoloji ve hızlı prototipleme.",
      "protokol": "Bluetooth, I2C, SPI, UART",
      "protokol_aciklama": "Kenar konnektörleri sayesinde çok sayıda sensöre aynı anda bağlanabilir.",
      "pin_yapisi": "25 pinli kenar konnektörü, 5 adet büyük timsah tipi klips yuvası.",
    },
    {
      "ad": "Micro:bit Genişleme Kartı","resim": "assets/microbitgenisletme.png",
      "tur": "Bağlantı ve Güç Arayüzü",
      "bilgi": "Micro:bit'in hassas pinlerini standart header yapısına dönüştürür. Üzerinde genellikle harici güç girişi ve buzzer gibi ek bileşenler bulunur. Pinlerin karmaşasını önler ve devre kurmayı hızlandırır.",
      "kullanim": "Karmaşık Micro:bit projelerinde breadboard bağlantısını kolaylaştırmak için kullanılır.",
      "protokol": "Donanım Arayüzü",
      "protokol_aciklama": "Fiziksel bir köprüdür, sinyal dönüşümü yapmaz.",
      "pin_yapisi": "Tüm Micro:bit pinleri + G/V çıkışları.",
    },
    {
      "ad": "ATtiny85 Mikrodenetleyici","resim": "assets/attiny85.png",
      "tur": "Minimalist Entegre Devre",
      "bilgi": "Sadece 8 pini bulunan, çok düşük güç tüketen bir mikrodenetleyicidir. 8 KB Flash belleği vardır. Arduino IDE ile programlanabilir. Küçük boyutlu projeler için mükemmeldir.",
      "kullanim": "Gömülü sistemler, küçük oyuncaklar ve tek amaca hizmet eden devreler.",
      "protokol": "I2C, SPI, ADC",
      "protokol_aciklama": "Kısıtlı pin sayısına rağmen yazılımsal olarak pek çok protokolü simüle edebilir.",
      "pin_yapisi": "PB0-PB5 (Giriş/Çıkış), VCC, GND.",
    },
    {
      "ad": "I2C 16x2 LCD Ekran","resim": "assets/lcdekran.png",
      "tur": "Görüntüleme Birimi",
      "bilgi": "2 satır ve her satırda 16 karakter gösterebilen kristal ekrandır. Arkasındaki I2C modülü sayesinde Arduino'nun sadece 2 pinini işgal eder. Arka ışığı yazılımsal olarak açılıp kapatılabilir.",
      "kullanim": "Sistem durum bilgilerini, sensör verilerini ve kullanıcı mesajlarını göstermek.",
      "protokol": "I2C (SDA, SCL)",
      "protokol_aciklama": "0x27 veya 0x3F adreslerini kullanarak haberleşir.",
      "pin_yapisi": "VCC, GND, SDA, SCL.",
    },
    {
      "ad": "Enkoderli DC Motor","resim": "assets/endokerlidcmotor.png",
      "tur": "Aktüatör / Geri Bildirimli Motor",
      "bilgi": "Standart DC motorun arkasına monte edilmiş bir optik veya manyetik enkoder içerir. Motorun kaç tur attığını ve anlık hızını hassas bir şekilde ölçebilir.",
      "kullanim": "Hassas mesafe kat etmesi gereken tekerlekli robotlar ve endüstriyel kollar.",
      "protokol": "Quadrature Faz (A/B kanalı)",
      "protokol_aciklama": "İki kanal arasındaki faz farkına bakarak dönüş yönü ve hızı hesaplanır.",
      "pin_yapisi": "Motor +/- , Enkoder VCC/GND/A/B.",
    },
    {
      "ad": "Dijital Multimetre","resim": "assets/dijitalmultimetre.png",
      "tur": "Ölçüm ve Test Cihazı",
      "bilgi": "Gerilim (Volt), Akım (Amper) ve Direnç (Ohm) değerlerini ölçer. Devrelerdeki kısa devre kontrolü ve komponent sağlamlık testi için olmazsa olmazdır.",
      "kullanim": "Devre kurulumu, hata ayıklama ve güç yönetimi analizi.",
      "protokol": "Manuel Ölçüm",
      "protokol_aciklama": "Problar aracılığıyla fiziksel temasla veri toplar.",
      "pin_yapisi": "COM, V/Ohm, 10A Girişleri.",
    },
    {
      "ad": "Fonksiyon Üreteci","resim": "assets/fonksiyonureteci.png",
      "tur": "Sinyal Kaynağı / Laboratuvar Cihazı",
      "bilgi": "Farklı frekans ve genliklerde sinüs, kare ve üçgen dalga formları üretir. Devrelerin tepkisini test etmek için kullanılır.",
      "kullanim": "Filtre devreleri testi, osilasyon analizi ve sensör simülasyonu.",
      "protokol": "Analog Sinyal Üretimi",
      "protokol_aciklama": "Frekans modülasyonu ve genlik ayarı üzerinden kontrol edilir.",
      "pin_yapisi": "BNC Çıkış Konnektörü.",
    },
    {
      "ad": "Transistör Seti (BJT/MOSFET)","resim": "assets/transistor.png",
      "tur": "Yarı İletken Anahtarlama Elemanı",
      "bilgi": "Küçük bir akım veya voltajla büyük akımları kontrol etmeye yarar. Sinyal yükseltici veya anahtar olarak çalışır.",
      "kullanim": "Yüksek güçlü motorları sürmek, sinyal işlemek ve lojik kapılar oluşturmak.",
      "protokol": "Analog Kontrol",
      "protokol_aciklama": "Base veya Gate ucuna gelen tetikleme ile akış kontrol edilir.",
      "pin_yapisi": "Emitter, Base, Collector (BJT için).",
    },
    {
      "ad": "Piezo Buzzer","resim": "assets/piezobuzzer.png",
      "tur": "Ses Çıkış Elemanı",
      "bilgi": "Elektrik enerjisini mekanik titreşime dönüştürerek ses üretir. Farklı frekanslarda tonlar çalabilir.",
      "kullanim": "Uyarı sinyalleri, melodi çalma ve alarm sistemleri.",
      "protokol": "Kare Dalga / PWM",
      "protokol_aciklama": "Uygulanan frekansın periyoduna göre sesın tonu değişir.",
      "pin_yapisi": "Artı (+) ve Eksi (-) uçlar.",
    },
    {
      "ad": "Potansiyometre (10K)","resim": "assets/potansiyometre.png",
      "tur": "Giriş / Ayarlı Direnç",
      "bilgi": "Üç uçlu, değeri manuel olarak değiştirilebilen bir dirençtir. Orta uçtan alınan voltaj, milin çevrilme açısına göre 0V ile VCC arasında değişir. Analog verilerin kontrolünde (ses açma, hız ayarı) kullanılır.",
      "kullanim": "Motor hızı kontrolü, LED parlaklık ayarı (dimmer) ve LCD ekran kontrast ayarı.",
      "protokol": "Analog Sinyal",
      "protokol_aciklama": "Direnç bölücü prensibiyle çalışır. Siber güvenlikte; fiziksel manipülasyonla sistem eşik değerlerini değiştirmek için kullanılabilir.",
      "pin_yapisi": "VCC, Sinyal (Orta), GND.",
    },
    {
      "ad": "Elektrolitik Kondansatör","resim": "assets/elektrolitikkondansator.png",
      "tur": "Pasif / Enerji Depolama",
      "bilgi": "Elektrik enerjisini elektrik alanında depolayan devre elemanıdır. Filtreleme, zamanlama ve voltaj regülasyonunda kullanılır. Kutupludur, ters bağlanması durumunda fiziksel hasar alabilir.",
      "kullanim": "Güç kaynağı gürültülerini temizleme ve ani voltaj dalgalanmalarını engelleme.",
      "protokol": "Pasif Bileşen",
      "protokol_aciklama": "Yük depolama kapasitesi (Farad) ile tanımlanır.",
      "pin_yapisi": "Anot (+), Katot (-).",
    },
    {
      "ad": "Direnç Seti (Ohm)","resim": "assets/direncohm.png",
      "tur": "Pasif / Akım Sınırlayıcı",
      "bilgi": "Devreden geçen elektrik akımına karşı zorluk gösteren temel elemandır. Üzerindeki renk kodları ile değeri (Ohm) hesaplanır. Voltaj bölücü ve akım sınırlayıcı olarak her devrede bulunur.",
      "kullanim": "LED'lerin yanmasını önlemek, hassas sensörleri korumak ve pull-up/pull-down direnci oluşturmak.",
      "protokol": "Pasif Bileşen",
      "protokol_aciklama": "Ohm kanuna (V=I*R) göre çalışır.",
      "pin_yapisi": "Kutupsuz (Yön fark etmez).",
    },
    {
      "ad": "LED (Işık Yayan Diyot)","resim": "assets/led.png",
      "tur": "Çıkış / Optoelektronik",
      "bilgi": "Üzerinden akım geçtiğinde ışık yayan yarı iletken bir elemandır. Sadece tek yönde akım geçirir. Farklı renklerde ve güçlerde (RGB, Power LED) çeşitleri bulunur.",
      "kullanim": "Sistem durum bildirimleri, aydınlatma ve sinyalizasyon projeleri.",
      "protokol": "Dijital/Analog (PWM)",
      "protokol_aciklama": "Anot (+) ve Katot (-) uçları doğru bağlanmalıdır.",
      "pin_yapisi": "Anot (Uzun bacak), Katot (Kısa bacak).",
    },
    {
      "ad": "Diyot (1N4007)","resim": "assets/1n4007diyot.png",
      "tur": "Pasif / Yarı İletken",
      "bilgi": "Akımın sadece tek yönde akmasına izin veren, ters yöndeki akımı engelleyen bir devre elemanıdır. AC voltajı DC'ye çevirmek (Rektifikasyon) için kullanılır.",
      "kullanim": "Ters kutup koruması, motorlardaki geri besleme voltajını engelleme (Flyback diyot).",
      "protokol": "Pasif Bileşen",
      "protokol_aciklama": "Bariyer voltajı (genellikle 0.7V) aşıldığında iletime geçer.",
      "pin_yapisi": "Anot (+), Katot (- Çizgili taraf).",
    }
  ];

  List<String> secilenParcalar = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
  title: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    mainAxisSize: MainAxisSize.min,
    children: [
      Text(
        "LABORATUVARINIZ",
        style: TextStyle(
          color: Colors.white, 
          fontWeight: FontWeight.bold,
          fontSize: 20,
        ),
      ),
      Container(
        margin: EdgeInsets.only(top: 4),
        height: 3,
        width: 195,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10), 
        ),
      ),
    ],
  ),
  backgroundColor: Colors.transparent,
  elevation: 0,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 17.0),
            child: Center(
                child: Text("Hoş geldin, ${widget.kullaniciAdi}",
                    style: TextStyle(color: Colors.white70))),
          ),
        ],
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF414288),
              Color(0xFFB0DB43),
            ],
          ),
        ),
        child: CustomScrollView( 
          slivers: [
            SliverToBoxAdapter(child: SizedBox(height: 100)), 

            SliverToBoxAdapter(
              child: CarouselSlider(
                options: CarouselOptions(
                  height: 250.0, 
                  autoPlay: true,
                  enlargeCenterPage: true,
                  aspectRatio: 16 / 9,
                  autoPlayCurve: Curves.fastOutSlowIn,
                  enableInfiniteScroll: true,
                  viewportFraction: 0.8,
                ),
                items: sliderResimleri.map((resimYolu) {
                  return Container(
                    margin: EdgeInsets.symmetric(horizontal: 5.0),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 5)],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: Image.asset(resimYolu, fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => 
                        Container(color: Colors.white24, child: Icon(Icons.image, color: Colors.white))),
                    ),
                  );
                }).toList(),
              ),
            ),

            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 25, 20, 10),
                child: Text(
                  "Projen için bileşenleri seç:",
                  style: TextStyle(color: Colors.white, fontSize: 29, fontWeight: FontWeight.w300),
                ),
              ),
            ),

            SliverPadding(
              padding: EdgeInsets.fromLTRB(15, 0, 15, 120),
              sliver: SliverGrid(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3, 
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                  childAspectRatio: 1.6, 
                ),
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    bool isSelected = secilenParcalar.contains(parcalar[index]["ad"]);
                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DetaySayfasi(parcaBilgisi: parcalar[index]),
                          ),
                        );
                      },
                      child: Container(
                        padding: EdgeInsets.all(5),
                        decoration: BoxDecoration(
                          color: isSelected ? Colors.white.withOpacity(0.3) : Colors.white.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: isSelected ? Colors.white : Colors.white24, width: 1.5),
                        ),
                        child: Column(
                          children: [
                            Align(
                              alignment: Alignment.topRight,
                              child: IconButton(
                                padding: EdgeInsets.zero,
                                constraints: BoxConstraints(),
                                icon: Icon(
                                  isSelected ? Icons.check_circle : Icons.add_circle_outline,
                                  color: Colors.white,
                                  size: 24,
                                ),
                                onPressed: () {
                                  setState(() {
                                    if (isSelected) {
                                      secilenParcalar.remove(parcalar[index]["ad"]);
                                    } else {
                                      secilenParcalar.add(parcalar[index]["ad"]!);
                                    }
                                  });
                                },
                              ),
                            ),
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Image.asset(
                                  parcalar[index]["resim"]!,
                                  fit: BoxFit.contain,
                                  errorBuilder: (context, error, stackTrace) {
                                    return Icon(Icons.broken_image, color: Colors.white24, size: 30);
                                    },
                                  ),
                                ),
                              ),
                            Padding(
                              padding: const EdgeInsets.only(bottom: 4.0),
                              child: Text(
                                parcalar[index]["ad"]!,
                                textAlign: TextAlign.center,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                  childCount: parcalar.length,
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: secilenParcalar.isNotEmpty
          ? FloatingActionButton.extended(
              backgroundColor: Colors.white,
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => RaporSayfasi(
                      secilenler: secilenParcalar,
                      isim: widget.kullaniciAdi,
                    ),
                  ),
                );
              },
              label: Text("Proje Raporu Oluştur (${secilenParcalar.length})",
                  style: TextStyle(color: Color(0xFF414288), fontWeight: FontWeight.bold)),
              icon: Icon(Icons.assignment, color: Color(0xFF414288)),
            )
          : null,
    );
  }
}