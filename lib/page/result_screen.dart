
import 'package:flutter/material.dart';

class ResultScreen extends StatelessWidget {
  final String disease;
  final double probability;

  // Constructor สำหรับรับค่าโรคและความน่าจะเป็น
  ResultScreen({required this.disease, required this.probability});

  // ฟังก์ชันสำหรับแสดงคำแนะนำการรักษาตามโรค
  String getTreatmentSuggestion(String disease) {
    switch (disease) {
      case 'FU-ringworm':
        return '''วิธีป้องกันตัวเองจากโรคกลากเกลื้อน:
1. ทำความสะอาดร่างกายให้ทั่ว อย่างน้อยวันละ 2 ครั้ง
2. หลังทำความสะอาดร่างกาย ควรเช็ดให้แห้ง
3. ควรเปลี่ยนเสื้อผ้าทุกวัน และหลีกเลี่ยงเสื้อผ้าที่อับชื้น
4. หลีกเลี่ยงการสัมผัสหรือใช้สิ่งของร่วมกับผู้ที่เป็นโรคกลากเกลื้อน''';
      case 'PA-cutaneous-larva-migrans':
        return '''การป้องกันจากโรคพยาธิชอนไชผิวหนัง:
1. อย่าเดินเท้าเปล่า นั่งหรือใช้มือสัมผัสดินที่สงสัยว่าปนเปื้อนมูลสัตว์
2. ถ่ายพยาธิในแมวและสุนัขเพื่อไม่ให้มีการแพร่ปรสิตสู่ดิน''';
      case 'VI-chickenpox':
        return '''วิธีรักษาโรคอีสุกอีใส:
1. ส่วนใหญ่อาการไม่รุนแรง และหายเองได้
2. การรักษาด้วยยาต้านไวรัสอาจทำให้ระยะเวลาการเป็นโรคสั้นลง
3. หากไข้สูง ให้เช็ดตัวลดไข้ ห้ามใช้ยาแอสไพริน
4. ทายา คาลาไมน์ เพื่อลดอาการคัน
5. ควรตัดเล็บให้สั้น เพื่อลดการเกาและการติดเชื้อแบคทีเรีย''';
      case 'VI-shingles':
        return '''การรักษาโรคงูสวัด:
1. ยาพาราเซตามอล หรือยาปฏิชีวนะบรรเทาอาการ
2. หลีกเลี่ยงการใช้ยาที่ไม่ใช่ยาที่แพทย์สั่ง
3. ห้ามเกาบริเวณผื่น และตัดเล็บให้สั้น
4. หมั่นล้างมือและรักษาความสะอาดอย่างสม่ำเสมอ''';
      case 'Normal skin':
        return 'สุขภาพผิวดี ไม่มีปัญหาผิวหนัง';
      default:
        return 'ไม่พบข้อมูลการรักษาเบื้องต้น';
    }
  }

  @override
  Widget build(BuildContext context) {
    String treatmentSuggestion = getTreatmentSuggestion(disease);

    return Scaffold(
      appBar: AppBar(
        title: Text('ผลการตรวจโรค'),
        backgroundColor: Colors.teal,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15.0),
            ),
            elevation: 5,
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    'ผลการตรวจโรค',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.teal,
                    ),
                  ),
                  SizedBox(height: 20),
                  Icon(
                    Icons.local_hospital,
                    size: 80,
                    color: Colors.teal,
                  ),
                  SizedBox(height: 20),
                  Text(
                    'Disease: $disease',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Probability: ${(probability * 100).toStringAsFixed(2)}%',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 30),
                  Text(
                    'คำแนะนำการรักษา:',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.teal,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    treatmentSuggestion,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                    ),
                    textAlign: TextAlign.left,
                  ),
                  SizedBox(height: 30),
                  ElevatedButton.icon(
                    onPressed: () {
                      Navigator.pop(context); // กลับไปหน้าก่อนหน้า
                    },
                    icon: Icon(Icons.arrow_back),
                    label: Text('Back'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.teal,
                      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                      textStyle: TextStyle(fontSize: 18),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
