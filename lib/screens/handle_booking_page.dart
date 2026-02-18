<<<<<<< HEAD
// ignore: depend_on_referenced_packages
import 'package:booking_barber_app/database/booking_repository.dart';
import 'package:booking_barber_app/screens/booking_page.dart';
=======
import 'dart:math';
>>>>>>> 8827ce40b5a8d8e67b2da2a3d4c00573249fa29a
// ignore: depend_on_referenced_packages
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';

<<<<<<< HEAD
var repository = BookingRepository();

=======
>>>>>>> 8827ce40b5a8d8e67b2da2a3d4c00573249fa29a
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
<<<<<<< HEAD
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        title: Text('รายละเอียดการจอง'),
        automaticallyImplyLeading: false,
      ),
=======
    var rnd = Random().nextInt(1000000);
    String bookingID = rnd.toString().padLeft(6, '0');
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(title: Text('รายละเอียดการจอง')),
>>>>>>> 8827ce40b5a8d8e67b2da2a3d4c00573249fa29a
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
<<<<<<< HEAD
              'รายละเอียดการจอง',
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
            ),
            Text('กรุณาตรวจสอบข้อมูลให้ครบถ้วน'),
            SizedBox(height: 20),

            Container(
=======
              'จองคิวสำเร็จ!',
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
            ),
            Text('กรุณาแสดงหน้าจอนี้ต่อพนักงานเมื่อถึงร้าน'),
            SizedBox(height: 20),

            Container(
              height: 360,
>>>>>>> 8827ce40b5a8d8e67b2da2a3d4c00573249fa29a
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
<<<<<<< HEAD
=======
                  SizedBox(height: 20),
                  Divider(thickness: 1),
                  SizedBox(height: 20),
                  Text('Booking ID'),
                  Text(
                    '#BK-$bookingID',
                    style: TextStyle(fontSize: 35, fontWeight: FontWeight.bold),
                  ),
>>>>>>> 8827ce40b5a8d8e67b2da2a3d4c00573249fa29a
                ],
              ),
            ),
            Padding(
<<<<<<< HEAD
              padding: EdgeInsets.only(left: 24, right: 24, top: 10),
              child: SizedBox(
                width: double.infinity,
                height: 50,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadiusGeometry.circular(12),
                        ),
                      ),
                      child: Text('กลับไปแก้ไข'),
                    ),
                    ElevatedButton(
                      onPressed: () => handleBooking(context),
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadiusGeometry.circular(12),
                        ),
                      ),
                      child: Text('ยืนยันการจอง'),
                    ),
                  ],
=======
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
>>>>>>> 8827ce40b5a8d8e67b2da2a3d4c00573249fa29a
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
<<<<<<< HEAD

  void handleBooking(BuildContext context) async {
    final result = await repository.createBooking(
      argDate.toString(),
      argTime,
      argService,
    );
    if (result.contains('Success')) {
      Navigator.push(
        // ignore: use_build_context_synchronously
        context,
        MaterialPageRoute(builder: (context) => BookingPage()),
      );
    } else {
      ScaffoldMessenger.of(
        // ignore: use_build_context_synchronously
        context,
      ).showSnackBar(SnackBar(content: Text(result)));
    }
  }
=======
>>>>>>> 8827ce40b5a8d8e67b2da2a3d4c00573249fa29a
}
