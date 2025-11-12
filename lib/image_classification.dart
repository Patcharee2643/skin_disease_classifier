import 'package:tflite_flutter/tflite_flutter.dart';
import 'dart:io';
import 'dart:typed_data';
import 'package:image/image.dart' as img;

Future<List<dynamic>> classifyImage(File image) async {
  final interpreter = await Interpreter.fromAsset('assets/mobilenet_skin_disease_model.tflite');

  Uint8List imageBytes = image.readAsBytesSync();
  img.Image? imageInput = img.decodeImage(imageBytes);

  // Resize รูปให้ตรงกับขนาดที่โมเดลต้องการ (224x224)
  img.Image resizedImage = img.copyResize(imageInput!, width: 224, height: 224);

  // เตรียม input สำหรับโมเดล
  var input = List.generate(1, (i) => List.generate(224, (j) => List.generate(224, (k) => List.filled(3, 0.0))));
  for (var x = 0; x < 224; x++) {
    for (var y = 0; y < 224; y++) {
      var pixel = resizedImage.getPixel(x, y);
      input[0][x][y][0] = img.getRed(pixel) / 255.0;
      input[0][x][y][1] = img.getGreen(pixel) / 255.0;
      input[0][x][y][2] = img.getBlue(pixel) / 255.0;
    }
  }

  // ประมวลผล
  var output = List.filled(1 * 5, 0.0).reshape([1, 5]); // assuming output shape is [1, 5] for 5 categories
  interpreter.run(input, output);

  // ปิด interpreter
  interpreter.close();

  // ชื่อของโรค
  List<String> labels = [
    'FU-ringworm',
    'PA-cutaneous-larva-migrans',
    'VI-chickenpox',
    'VI-shingles',
    'Normal skin'
  ];

  // แปลงค่าใน output[0] ให้เป็น List<double> ก่อน
List<double> probabilities = output[0].cast<double>();

// หาค่าความน่าจะเป็นสูงสุด
double maxProb = probabilities.reduce((curr, next) => curr > next ? curr : next);

// หาตำแหน่งของค่าความน่าจะเป็นสูงสุด
int maxIndex = probabilities.indexOf(maxProb);

  // ตรวจสอบว่าเปอร์เซ็นต์ความน่าจะเป็นเกิน 90% หรือไม่
  if (maxProb >= 0.90) {
  // แสดงผลลัพธ์
  print('จำแนกโรค: ${labels[maxIndex]}');
  print('เปอร์เซ็นต์ความน่าจะเป็น: ${(maxProb * 100).toStringAsFixed(2)}%');

  // แสดงเปอร์เซ็นต์ของโรคทั้งหมด
  for (int i = 0; i < labels.length; i++) {
    print('${labels[i]}: ${(output[0][i] * 100).toStringAsFixed(2)}%');
  }

  // คืนค่าผลการจำแนกโรคและเปอร์เซ็นต์
  return [labels[maxIndex], maxProb];
}
else {
    // ถ้าเปอร์เซ็นต์ไม่ถึง 90% แสดงข้อความที่เหมาะสม
    print('ความน่าจะเป็นต่ำเกินไปที่จะจำแนกโรคอย่างมั่นใจ');
    return ['ไม่สามารถจำแนกโรคได้อย่างมั่นใจ', maxProb];
  }
}