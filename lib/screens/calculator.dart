import 'package:flutter/material.dart';
import 'package:math_expressions/math_expressions.dart'; // Import ตัวช่วยคำนวณ

// ใช้ StatefulWidget ตาม PDF หน้า 53-66 เพื่อให้หน้าจอเปลี่ยนค่าได้เมื่อกดปุ่ม
class Calculator extends StatefulWidget {
  const Calculator({super.key});

  @override
  State<Calculator> createState() => _CalculatorState();
}

class _CalculatorState extends State<Calculator> {
  // ตัวแปรเก็บค่าที่จะแสดงบนหน้าจอ (State)
  String equation = "7+7"; // โจทย์ (ค่าเริ่มต้นตามรูป)
  String result = "14.0"; // ผลลัพธ์ (ค่าเริ่มต้นตามรูป)

  // ฟังก์ชันทำงานเมื่อกดปุ่ม
  void buttonPressed(String buttonText) {
    // ใช้ setState ตาม PDF หน้า 55 เพื่อสั่งให้หน้าจออัพเดท
    setState(() {
      if (buttonText == "C") {
        // กด C คือล้างค่า
        equation = "";
        result = "0";
      } else if (buttonText == "=") {
        // กด = ให้คำนวณผลลัพธ์
        try {
          Parser p = Parser();
          Expression exp = p.parse(equation);
          ContextModel cm = ContextModel();
          // คำนวณออกมาเป็นตัวเลขจริง
          result = '${exp.evaluate(EvaluationType.REAL, cm)}';
        } catch (e) {
          result = "Error";
        }
      } else {
        // กดตัวเลขหรือเครื่องหมาย ให้เอาไปต่อท้ายโจทย์เดิม
        if (equation == "0") {
          equation = buttonText;
        } else {
          equation = equation + buttonText;
        }
      }
    });
  }

  // สร้าง Widget ปุ่มกด เพื่อลดการเขียนโค้ดซ้ำ (Custom Widget)
  Widget buildButton(String buttonText, {Color textColor = Colors.deepPurple}) {
    // ใช้ Expanded เพื่อให้ปุ่มขยายเต็มพื้นที่ Row
    return Expanded(
      child: Container(
        margin: const EdgeInsets.all(10), // ระยะห่างรอบปุ่ม
        height: 80, // ความสูงปุ่ม
        // ใช้ OutlinedButton ตาม PDF หน้า 46
        child: OutlinedButton(
          style: OutlinedButton.styleFrom(
            shape: const CircleBorder(), // ทำให้เป็นวงกลมตามรูป
            side: const BorderSide(color: Colors.grey, width: 1), // ขอบสีเทา
            padding: const EdgeInsets.all(20),
          ),
          onPressed: () => buttonPressed(buttonText), // เรียกฟังก์ชันเมื่อกด
          child: Text(
            buttonText,
            style: TextStyle(
              fontSize: 30, // ขนาดตัวอักษรใหญ่ตามรูป
              fontWeight: FontWeight.bold,
              color: textColor, // สีตัวอักษร
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // AppBar สีฟ้าตามรูป
      appBar: AppBar(
        title: const Text("Calculator", style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.blue,
        centerTitle: true,
      ),
      // ใช้ Column จัดเรียงแนวตั้ง (บนลงล่าง) ตาม PDF หน้า 8
      body: Column(
        children: [
          // 1. ส่วนแสดงโจทย์ (equation)
          Container(
            alignment: Alignment.centerLeft, // ชิดซ้าย
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
            child: Text(
              equation,
              style: const TextStyle(fontSize: 35, fontWeight: FontWeight.bold),
            ),
          ),

          // 2. ส่วนแสดงผลลัพธ์ (result) มีพื้นหลังสีเทา
          Container(
            alignment: Alignment.centerRight, // ชิดขวา
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Container(
              padding: const EdgeInsets.all(10),
              color: Colors.grey[400], // สีพื้นหลังเทาเข้มตามรูป
              child: Text(
                result,
                style: const TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          const Spacer(), // ดันปุ่มกดลงไปด้านล่างสุด
          // 3. ส่วนปุ่มกด (Keypad) ใช้ Row จัดแนวนอน ตาม PDF หน้า 21

          // แถวที่ 1 (7, 8, 9, +)
          Row(
            children: [
              buildButton("7"),
              buildButton("8"),
              buildButton("9"),
              buildButton("+"),
            ],
          ),

          // แถวที่ 2 (4, 5, 6, -)
          Row(
            children: [
              buildButton("4"),
              buildButton("5"),
              buildButton("6"),
              buildButton("-"),
            ],
          ),

          // แถวที่ 3 (1, 2, 3, *)
          Row(
            children: [
              buildButton("1"),
              buildButton("2"),
              buildButton("3"),
              buildButton("*"),
            ],
          ),

          // แถวที่ 4 (C, 0, =, /)
          Row(
            children: [
              buildButton("C"), // ปุ่ม Clear
              buildButton("0"),
              buildButton("="), // ปุ่มเท่ากับ
              buildButton("/"),
            ],
          ),
          const SizedBox(height: 20), // เว้นระยะขอบล่างนิดหน่อย
        ],
      ),
    );
  }
}
