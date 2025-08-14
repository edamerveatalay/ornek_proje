import 'package:flutter/material.dart';
import 'package:ornek_proje/screens/home_screen.dart';

void main() {
  runApp(Uygulamam()); //uygulamayı çalıştırmayı sağlayan fonksiyon
  //çalıştırmak istediğin classı bu komutun içine yazacağız
}

class Uygulamam extends StatelessWidget {
  const Uygulamam({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      //görünüm oluşturmak için MaterialApp kullanmamız lazım
      debugShowCheckedModeBanner:
          false, //sağ üstteki debug- çalıştırma işaretini kapatır
      theme: ThemeData(
        //temasını ayarlıyoruz uygulamanın
        fontFamily: ("Nunito"), //fontu burada ekliyoruz
      ),
      home: HomeScreen(),
    );
  }
}
