import 'package:flutter/material.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'display_picture_screen.dart'; // นำเข้าไฟล์แสดงผลลัพธ์
import 'display_picture_screen2.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  File? _image; // ตัวแปรเก็บรูป

  // ฟังก์ชันเลือกภาพจากแกลอรี่
  Future pickImageFromGallery() async {
    final image = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (image != null) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) =>
              DisplayPictureScreen2(imagePath: image.path), // ส่งไปหน้าแสดงภาพ
        ),
      );
    }
  }

  // ฟังก์ชันถ่ายรูป
  Future takePicture() async {
    final image = await ImagePicker().pickImage(source: ImageSource.camera);
    if (image != null) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) =>
              DisplayPictureScreen(imagePath: image.path), // ส่งไปหน้าแสดงภาพ
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFE0F7FA), // สีพื้นหลังแบบเรียบง่าย
      appBar: AppBar(
        title: Text(
          'Skin Disease Classifier',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.teal, // ใช้สีเดียวกับ ResultScreen
      ),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                
                Center(
                  // ห่อด้วย Center เพื่อให้ Row อยู่ตรงกลางจอ
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment
                        .center, // จัดเรียงให้ภาพอยู่ตรงกลางในแนวนอน
                    children: [
                      Image.asset(
                        'images/csc.png',
                        height: 100, // ปรับขนาดภาพตามต้องการ
                        fit: BoxFit.cover,
                      ),
                      SizedBox(width: 10), // เพิ่มช่องว่างระหว่างภาพ
                      Image.asset(
                        'images/ku.png',
                        height: 100, // ปรับขนาดภาพตามต้องการ
                        fit: BoxFit.cover,
                      ),
                      SizedBox(width: 10), // เพิ่มช่องว่างระหว่างภาพ
                      Image.asset(
                        'images/kuse.png',
                        height: 100, // ปรับขนาดภาพตามต้องการ
                        fit: BoxFit.cover,
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20),
                Image.asset(
                  'images/doctor.png',
                  // height: 200,
                  // fit: BoxFit.cover,
                ),
                SizedBox(height: 30),
                // ปุ่มถ่ายรูป
                ElevatedButton.icon(
                  onPressed: takePicture,
                  icon: Icon(Icons.photo_camera),
                  style: ElevatedButton.styleFrom(
                    foregroundColor: Colors.white,
                    backgroundColor: Colors.green,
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
                SizedBox(height: 20),
                // ปุ่มเลือกรูปภาพจากแกลอรี่
                ElevatedButton.icon(
                  onPressed: pickImageFromGallery,
                  icon: Icon(Icons.photo),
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
                    'Select from Gallery',
                    style: TextStyle(fontSize: 20),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
