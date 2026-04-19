import 'package:flutter/material.dart';

class DetaySayfasi extends StatelessWidget {
  final Map<String, String> parcaBilgisi;

  DetaySayfasi({required this.parcaBilgisi});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text(
          parcaBilgisi["ad"]!,
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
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
          padding: EdgeInsets.only(top: 110, left: 20, right: 20, bottom: 30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  padding: EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.9),
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 20,
                        spreadRadius: 5,
                      )
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Image.asset(
                      parcaBilgisi["resim"]!,
                      height: 200,
                      width: 200,
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) => Icon(
                        Icons.memory, 
                        size: 100,
                        color: Color(0xFF629460), 
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 30),
              _bilgiKutusu("Genel Tanım ve Mimari", parcaBilgisi["bilgi"]!, Icons.account_tree),
              _bilgiKutusu("Kullanım Alanları", parcaBilgisi["kullanim"]!, Icons.settings_suggest),
              
              Row(
                children: [
                  Expanded(child: _bilgiKutusu("Protokol", parcaBilgisi["protokol"]!, Icons.hub)),
                  SizedBox(width: 10),
                  Expanded(child: _bilgiKutusu("Pin Yapısı", parcaBilgisi["pin_yapisi"]!, Icons.reorder)),
                ],
              ),
              
              _bilgiKutusu("Siber Güvenlik & Haberleşme Analizi", parcaBilgisi["protokol_aciklama"]!, Icons.shield_outlined),

              SizedBox(height: 25),
              Center(
                child: OutlinedButton.icon(
                  icon: Icon(Icons.arrow_back_ios_new, size: 18),
                  label: Text("BİLEŞEN LİSTESİNE DÖN", style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1.2)),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.white,
                    side: BorderSide(color: Colors.white, width: 2),
                    padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                    backgroundColor: Colors.black.withOpacity(0.05),
                  ),
                  onPressed: () => Navigator.pop(context),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _bilgiKutusu(String baslik, String icerik, IconData ikon) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(bottom: 15),
      padding: EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(ikon, color: Colors.white, size: 22),
              SizedBox(width: 10),
              Text(
                baslik,
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
              ),
            ],
          ),
          Divider(color: Colors.white30, height: 20),
          Text(
            icerik,
            style: TextStyle(
              color: Colors.white,
              fontSize: 14,
              height: 1.6,
              letterSpacing: 0.3,
            ),
          ),
        ],
      ),
    );
  }
}