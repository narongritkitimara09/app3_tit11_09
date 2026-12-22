import 'dart:math' as math;
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: const MenuPage(),
    );
  }
}

// หน้าเมนู (เริ่มต้นที่หน้านี้)
class MenuPage extends StatelessWidget {
  const MenuPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('เมนู')),
      body: Column(
        children: [
          ElevatedButton(
              onPressed: (){
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const Calculate1Page()
                    )
                );
              },
              child: const Text("พื้นที่วงกลม")
          )
        ],
      ),
    );
  }
}

// หน้าคํานวณพื้นที่วงกลม
class Calculate1Page extends StatefulWidget {
  const Calculate1Page({super.key});
  @override
  State<Calculate1Page> createState() => _Calculate1PageState();
}

class _Calculate1PageState extends State<Calculate1Page> {

  final radiusController = TextEditingController();

  double area = 0;
  double radius = 0;

  void calculate(){
    radius = double.tryParse(radiusController.text) ?? 0;

    setState(() {
      area = math.pi * radius * radius;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('คํานวณพื้นที่วงกลม')),
      body: Column(
        children: [
          Text("รัศมียาว $radius เมตร"),
          Text("พื้นที่เท่ากับ ${area.toStringAsFixed(2)} ตารางเมตร"),
          TextField(
            controller: radiusController,
            decoration: const InputDecoration(
                label: Text("ความยาวรัศมี (เมตร)"),
                icon: Icon(Icons.circle_outlined),
                iconColor: Colors.blue
            ),
            keyboardType: TextInputType.number,
          ),
          ElevatedButton(
              onPressed: calculate,
              child: const Text("คำนวน")
          )
        ],
      ),
    );
  }
}
