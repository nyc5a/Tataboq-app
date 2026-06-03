import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          title: Text('تطابق صور', style: TextStyle(color: Colors.white)),
          backgroundColor: const Color.fromARGB(255, 21, 47, 71),
        ),
        body: ImegPage(),
      ),
    ),
  );
}

class ImegPage extends StatefulWidget {
  const ImegPage({super.key});

  @override
  State<ImegPage> createState() => _ImegPageState();
}

class _ImegPageState extends State<ImegPage> {
  int leftImagesnum = 1;
  int rightimagenum = 2;

  void chingImage() {
    rightimagenum = Random().nextInt(5) + 1;
    leftImagesnum = Random().nextInt(5) + 1;
  }
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Text(
          leftImagesnum == rightimagenum ? 'مبروك طلعت كهبه' : 'حاول مرة اخرى',
          style: TextStyle(color: Colors.black, fontSize: 30),
        ),
        Row(
          children: [
            Expanded(
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    chingImage();
                  });
                },
                child: Image.asset('images/$leftImagesnum.png'),
              ),
            ),
            Expanded(
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    chingImage();
                  });
                },
                child: Image.asset('images/$rightimagenum.png'),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
