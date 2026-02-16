import 'dart:math';
// ignore: depend_on_referenced_packages
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';

class HandleBookingPage extends StatelessWidget {
  final DateTime argDate;
  final String argService;
  final String argTime;
  const HandleBookingPage({
    super.key,
    required this.argDate,
    required this.argService,
    required this.argTime,
  });

  @override
  Widget build(BuildContext context) {
    String formatedDate = DateFormat('yyyy-MM-dd').format(argDate);
    var rnd = Random().nextInt(1000000);
    String bookingID = rnd.toString().padLeft(6, '0');
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(title: Text('รายละเอียดการจอง')),
      body: Center(
        child: Column(
          children: [
            SizedBox(height: 40),
            Icon(
              Icons.check_circle_outline,
              color: Colors.green[300],
              size: 90,
            ),
            SizedBox(height: 10),
            Text(
              'จองคิวสำเร็จ!',
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
            ),
            Text('กรุณาแสดงหน้าจอนี้ต่อพนักงานเมื่อถึงร้าน'),
            SizedBox(height: 20),

            Container(
              height: 360,
              width: double.infinity,
              padding: EdgeInsets.all(20),
              margin: EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'ชื่อลูกค้า',
                        style: TextStyle(fontSize: 17, color: Colors.grey),
                      ),
                      Text(
                        'คุณลูกค้า',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 30),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'บริการ',
                        style: TextStyle(fontSize: 17, color: Colors.grey),
                      ),
                      Text(
                        argService,
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 30),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'เวลา',
                        style: TextStyle(fontSize: 17, color: Colors.grey),
                      ),
                      Text(
                        argTime,
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 30),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'วันที่',
                        style: TextStyle(fontSize: 17, color: Colors.grey),
                      ),
                      Text(
                        formatedDate,
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                  Divider(thickness: 1),
                  SizedBox(height: 20),
                  Text('Booking ID'),
                  Text(
                    '#BK-$bookingID',
                    style: TextStyle(fontSize: 35, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.all(24),
              child: SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(12),
                    ),
                  ),
                  child: Text('กลับสู่หน้าหลัก'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
