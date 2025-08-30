
import 'package:flutter/material.dart';
import 'package:flutter_practica/incioeventos/page1.dart';
import 'package:flutter_practica/incioeventos/page2.dart';
import 'package:flutter_practica/incioeventos/page3.dart';
import 'package:flutter_practica/incioeventos/page4.dart';
class rutas extends StatelessWidget {
  final int index;
  const rutas({Key?key,required this.index}): super(key:key);

  @override
  Widget build(BuildContext context) {
    List<Widget> mylist=[
       Page1(),
      const page2(),
      const Page3(),
      const Page4(),
    ];
    return mylist[index];
  }
}