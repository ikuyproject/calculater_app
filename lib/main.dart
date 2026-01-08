import 'package:flutter/material.dart';
// Import ไฟล์หน้าจอเครื่องคิดเลขเข้ามา
import 'package:my_calculator/screens/calculator.dart';

void main() {
  runApp(const MyApp());
}

// สร้าง Stateless Widget เป็นตัวหลักของแอป ตาม PDF หน้า 53
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // ปิดป้าย Debug มุมขวาบน
      title: 'Calculator App',
      theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: true),
      // เรียกใช้ Widget Calculator ที่เราสร้างไว้ในขั้นตอนที่ 3
      home: const Calculator(),
    );
  }
}
