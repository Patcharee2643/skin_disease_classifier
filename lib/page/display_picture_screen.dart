import 'package:flutter/material.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart'; // เพิ่มการใช้งาน image_picker
import 'package:skin_disease_classifier/image_classification.dart';
import 'result_screen.dart'; // นำเข้า ResultScreen สำหรับแสดงผลการวิเคราะห์

class DisplayPictureScreen extends StatefulWidget {
  final String imagePath;

  const DisplayPictureScreen({Key? key, required this.imagePath}) : super(key: key);

  @override
  _DisplayPictureScreenState createState() => _DisplayPictureScreenState();
}

class _DisplayPictureScreenState extends State<DisplayPictureScreen> {
  late String _imagePath;

  @override
  void initState() {
    super.initState();
    _imagePath = widget.imagePath; // ตั้งค่า path ของรูปที่ถ่าย
  }

  // ฟังก์ชันถ่ายรูปใหม่
  Future<void> takePictureAgain() async {
    final image = await ImagePicker().pickImage(source: ImageSource.camera);
    if (image != null) {
      setState(() {
        _imagePath = image.path; // อัพเดต path ของรูปที่ถ่ายใหม่
      });
    }
  }

  // ฟังก์ชันวิเคราะห์โรค
  Future<void> analyzeDisease(BuildContext context) async {
    var result = await classifyImage(File(_imagePath));
    String disease = result[0];
    double probability = result[1];

    // นำไปยังหน้าแสดงผลการวิเคราะห์
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ResultScreen(disease: disease, probability: probability),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('แสดงภาพ'),
        backgroundColor: const Color.fromRGBO(0, 150, 136, 1), // ปรับธีมของ AppBar ให้เข้ากับธีมหลัก
      ),
      backgroundColor: Color(0xFFE0F7FA), // สีพื้นหลังของหน้าจอ
      body: SingleChildScrollView( // เพิ่มการเลื่อนเนื้อหา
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
                  ClipRRect(
                    borderRadius: BorderRadius.circular(15),
                    child: Image.file(File(_imagePath), fit: BoxFit.cover), // แสดงรูปภาพที่ถ่ายหรือเลือก
                  ),
                  SizedBox(height: 20),
                  ElevatedButton.icon(
                  onPressed: takePictureAgain,
                  icon: Icon(Icons.photo_camera),
                  style: ElevatedButton.styleFrom(
                    foregroundColor: Colors.white,
                    backgroundColor: Colors.orange,
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                    textStyle: TextStyle(fontSize: 18),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  label: Text(
                    'Take a Picture',
                    style: TextStyle(fontSize: 20),
                  ),
                ),
                  SizedBox(height: 10),
                  ElevatedButton.icon(
                    onPressed: () => analyzeDisease(context), // เรียกฟังก์ชันวิเคราะห์โรค
                    icon: Icon(Icons.check),
                    label: Text('ตรวจโรคเลย'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                      textStyle: TextStyle(fontSize: 18),
                    ),
                  ),
                  SizedBox(height: 30),
                  Text(
                    'คำแนะนำ: ควรใช้แอปนี้เพื่อถ่ายภาพเฉพาะผิวหนังเท่านั้น เพื่อให้ได้ผลการวินิจฉัยที่แม่นยำและเหมาะสมที่สุด',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: Colors.red,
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
