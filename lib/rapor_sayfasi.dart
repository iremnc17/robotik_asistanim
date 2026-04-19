import 'package:flutter/material.dart';

class RaporSayfasi extends StatelessWidget {
  final List<String> secilenler; 
  final String isim; 

  RaporSayfasi({required this.secilenler, required this.isim});

  String projeOnerisiOlustur() {
    if (secilenler.isEmpty) {
      return "⚠️ Henüz bir bileşen seçmediniz. Lütfen laboratuvar sayfasına dönüp sistem parçalarını belirleyin.";
    }

    String raporMetni = "";
    if (secilenler.contains("HC-SR04 Mesafe Sensörü") &&

        (secilenler.contains("L298N Çift Motor Sürücü") || secilenler.contains("Enkoderli DC Motor"))) {

      raporMetni += "🤖 PROJE: Otonom Engelden Kaçan Robot\nAnaliz: Seçtiğiniz mesafe sensörü 'göz', motor sürücü ise 'ayak' görevi görerek kendi kendine yolunu bulan bir sistem oluşturur.\n\n";

    }

    if (secilenler.contains("ESP8266 Wi-Fi Modülü (NodeMCU)") || secilenler.contains("Micro:bit v2")) {

      raporMetni += "🌐 PROJE: Nesnelerin İnterneti (IoT) Tabanlı Takip Sistemi\nAnaliz: Wi-Fi veya Bluetooth kabiliyetlerini kullanarak sensör verilerini internete aktarabilir veya robotu uzaktan kontrol edebilirsiniz.\n\n";

    }
    if (secilenler.contains("DHT11 Sıcaklık ve Nem Sensörü") && secilenler.contains("I2C 16x2 LCD Ekran")) {

      raporMetni += "📊 PROJE: Dijital İklimlendirme ve Gözlem İstasyonu\nAnaliz: Ortam verilerini DHT11 ile okuyup, I2C protokolü üzerinden LCD ekrana anlık olarak yazdıran profesyonel bir cihaz yapabilirsiniz.\n\n";

    }

    if (secilenler.contains("PIR Hareket Sensörü (HC-SR501)") && secilenler.contains("Piezo Buzzer")) {

      raporMetni += "🚨 PROJE: Akıllı Güvenlik Alarmı\nAnaliz: PIR sensörü bir hareket algıladığında, Piezo buzzer üzerinden sesli uyarı veren bir güvenlik prototipi tasarlayabilirsiniz.\n\n";

    }


    if (secilenler.contains("ATtiny85 Mikrodenetleyici") || secilenler.contains("Arduino Uno R3 (ATmega328P)")) {

      raporMetni += "⚙️ PROJE: Gömülü Sistem Tasarımı\nAnaliz: Seçtiğiniz işlemci mimarisi üzerine özel algoritmalar yazarak sistemi tek bir çip üzerinden yönetebilirsiniz.\n\n";

    }


    if (secilenler.contains("Potansiyometre (10K)") && secilenler.contains("LED (Işık Yayan Diyot)")) {

      raporMetni += "💡 PROJE: Manuel Işık ve Hız Kontrolü\nAnaliz: Potansiyometre ile analog voltajı kontrol edip, LED parlaklığını veya motor hızını manuel olarak ayarlayan bir sistem tasarlayabilirsiniz.\n\n";

    }



    if (secilenler.contains("Diyot (1N4007)") && secilenler.contains("Elektrolitik Kondansatör") && secilenler.contains("Direnç Seti (Ohm)")) {

      raporMetni += "🔌 PROJE: Korumalı Güç Kaynağı Modülü\nAnaliz: Diyot ile ters bağlantı koruması, kondansatör ile voltaj regülasyonu ve dirençler ile akım sınırlaması yaparak güvenli bir besleme katı oluşturabilirsiniz.\n\n";

    }


    if (secilenler.contains("LED (Işık Yayan Diyot)") && secilenler.contains("PIR Hareket Sensörü (HC-SR501)")) {

      raporMetni += "🔦 PROJE: Akıllı Aydınlatma Prototipi\nAnaliz: Hareket algılandığında LED'leri devreye sokan, enerji tasarruflu bir aydınlatma sistemi kurabilirsiniz.\n\n";

    }


    if (raporMetni == "") {

      raporMetni = "✅ PROJE: Özel Mekatronik Sistem Tasarımı\nAnaliz: Seçtiğiniz bileşenler spesifik bir görev için özelleştirilmiş. Bu parçaları kullanarak verimli bir elektronik devre inşa edebilirsiniz.";

    }

    return raporMetni;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text("Teknik Analiz Raporu", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: IconThemeData(color: Colors.white),
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF07182C),
              Color(0xFF024B94), 
            ],
          ),
        ),
        child: SingleChildScrollView(
          padding: EdgeInsets.only(top: 120, left: 20, right: 20, bottom: 40),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.9),
                  borderRadius: BorderRadius.circular(25),
                  boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 15)],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          backgroundColor: Color(0xFF629460),
                          child: Icon(Icons.person, color: Colors.white),
                        ),
                        SizedBox(width: 15),
                        Text(
                          "Sayın  $isim",
                          style: TextStyle(color: Color(0xFF629460), fontSize: 20, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    Divider(height: 30),
                    Text(
                      "Seçilen bileşenlerin teknik analizi tamamlanmış ve projeniz için optimize edilmiş mimari öneriler aşağıda sunulmuştur.",
                      style: TextStyle(color: Colors.black87, fontSize: 14, height: 1.4),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 30),

              Text("📋 Seçilen Bileşen Envanteri", 
                style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
              SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: secilenler.map((parca) => Container(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.white30),
                  ),
                  child: Text(parca, style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w500)),
                )).toList(),
              ),
              
              SizedBox(height: 35),

              Row(
                children: [
                  Icon(Icons.lightbulb, color: Colors.white, size: 28),
                  SizedBox(width: 10),
                  Text("Mühendislik Önerileri", 
                    style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
                ],
              ),
              SizedBox(height: 15),
              
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(25),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(color: Colors.white24),
                ),
                child: Text(
                  projeOnerisiOlustur(),
                  style: TextStyle(color: Colors.white, fontSize: 16, height: 1.7, letterSpacing: 0.5),
                ),
              ),
              
              SizedBox(height: 40),

              Center(
                child: Column(
                  children: [
                    Text("© 2026 Robo-Build Laboratuvarı", style: TextStyle(color: Colors.white60, fontSize: 12)),
                    SizedBox(height: 20),
                    ElevatedButton.icon(
                      icon: Icon(Icons.refresh),
                      label: Text("SEÇİMLERİ GÜNCELLE"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Color(0xFF629460),
                        padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                      ),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}