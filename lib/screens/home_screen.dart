import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _counter = 5;
  void _incrementCounter() {
    _counter += 1; //sayacı bir artırıyoruz bu fonk çağrıldığında
    setState(() {}); //değer değişti durumu değiştir demek
  } //artırma fonksiyonu

  void _resetCounter() {
    _counter = 0;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF191919),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                //ilk önce neyi verirsen ilk o gözükür stackte ve column gibi dizilmesini sağlar
                Image.asset('assets/images/zikirmatik.png', width: 300),
                Positioned(top: 46, right: 80, child: _counterText()),
                Positioned(bottom: 30, child: _incrementButton()),
                Positioned(right: 75, bottom: 114, child: _resetButton()),
              ],
            ),
          ],
        ),
      ),
    );
  }

  GestureDetector _resetButton() {
    return GestureDetector(
      onTap: _resetCounter,
      child: Container(
        width: 30,
        height: 30,
        decoration: BoxDecoration(
          //color: Colors.red, görmek için renk ekledik silince şeffaf oldu aynı renk oldu görselle
          borderRadius: BorderRadius.circular(60),
        ),
      ),
    );
  }

  GestureDetector _incrementButton() {
    return GestureDetector(
      onTap: _incrementCounter,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.red,
          borderRadius: BorderRadius.circular(60),
        ),
        width: 90,
        height: 90,
      ),
    );
  }

  Text _counterText() {
    return Text(
      //vereceğin sonraki eleman öncekinin üstüne eklenir
      '$_counter',
      //'0' içine yazdığımız sayi
      style: const TextStyle(
        fontFamily: 'Digital7',
        fontSize: 50,
        color: Colors.white,
      ),
    );
  }
}
