<<<<<<< HEAD
import 'package:booking_barber_app/database/booking_repository.dart';
=======
>>>>>>> 8827ce40b5a8d8e67b2da2a3d4c00573249fa29a
import 'package:booking_barber_app/screens/handle_booking_page.dart';
import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';

class BookingPage extends StatefulWidget {
  const BookingPage({super.key});

  @override
  State<BookingPage> createState() => _BookingPageState();
}

class _BookingPageState extends State<BookingPage> {
  DateTime selectedDay = DateTime.now(); //วันที่ถูกเลือกไปแล้ว
  DateTime focusedDay = DateTime.now(); //วันที่เลือก
<<<<<<< HEAD

  String? selectedDate;
  String? selectedService; //รูปแบบการทำผมที่เลือก
  String? selectedTime; //เวลาที่ถูกเลือก
=======
  String? selectedTime; //เวลาที่ถูกเลือก
  String? selectedService; //รูปแบบการทำผมที่เลือก
  String? selectedDate;
>>>>>>> 8827ce40b5a8d8e67b2da2a3d4c00573249fa29a
  List<String> occupiedSlots = [];

  //รายการบริการของร้านทำผม
  List<String> service = [
    'ตัดผมชาย',
    'ตัดผมหญิง',
    'สระไดร์',
    'ทำสีผม',
    'โกนหนวด',
  ];

  //รายการเวลาที่รับจอง
  List<String> allTimeSlot = [
    '09:00 น.',
    '10:00 น.',
    '11:00 น.',
    '13:00 น.',
    '14:00 น.',
    '15:00 น.',
    '16:00 น.',
    '17:00 น.',
  ];

<<<<<<< HEAD
  final BookingRepository repository = BookingRepository();

  Future<void> loadOccupiedSlot() async {
    String dateString = selectedDay.toIso8601String().split('T')[0];
    //var occupied = occupiedSlots;
    final occupied = await repository.getOccupiedSlots(dateString);

    setState(() {
      selectedDate = dateString;
      occupiedSlots = occupied;
=======
  Future<void> loadOccupiedSlot() async {
    selectedDate = selectedDay.toIso8601String().split('T')[0];
    //var occupied = occupiedSlots;

    setState(() {
      occupiedSlots = [];
>>>>>>> 8827ce40b5a8d8e67b2da2a3d4c00573249fa29a
      selectedTime = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('จองคิวทำผม')),
      body: SingleChildScrollView /*ป้องกันหน้าจอล้น*/ (
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. ส่วนของวันที่ calendar
            TableCalendar(
              focusedDay: focusedDay,
              firstDay: DateTime.now(),
              lastDay: DateTime.now().add(Duration(days: 30)),
              selectedDayPredicate:
                  (
                    day,
                  ) /*ตรวจสอบวันที่ day ในปฏิทิน กับวันที่ถูกเลือกมาก่อน selectedDay*/ {
                    return isSameDay(selectedDay, day);
                  },
              onDaySelected: (stdDay, fcsDay) {
                setState(() {
                  selectedDay = stdDay;
                  focusedDay = fcsDay;
                });
<<<<<<< HEAD
=======

>>>>>>> 8827ce40b5a8d8e67b2da2a3d4c00573249fa29a
                loadOccupiedSlot();
              },
            ),

            // 2. ส่วนของเลือกรูปแบบการบริการ
            //Text('วันที่เลือก $selectedDate'),
            //Text(DateTime.now().toIso8601String()),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: Text(
                'เลือกรูปแบบบริการ : ',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: Wrap(
                spacing: 8.0,
                children: service.map((serve) {
                  return ChoiceChip(
                    label: Text(serve),
                    selected: selectedService == serve,
                    onSelected: (selected) {
                      setState(() {
                        selectedService = selected ? serve : null;
                      });
                    },
                    selectedColor: Colors.blue,
                    labelStyle: TextStyle(
                      color: selectedService == serve
                          ? Colors.white
                          : Colors.black,
                    ),
                  );
                }).toList(),
              ),
            ),

            // 3. ส่วนเลือกเวลา
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: Text(
                'เลือกเวลาที่ว่าง : ',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            GridView.builder(
              shrinkWrap: true,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4, //จำนวน 4 คอลัมน์ ต่อ 1 แถว
                childAspectRatio: 2, //ความกว้าง 2 เท่าของความสูง
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
              ),
              itemCount: allTimeSlot.length,
              itemBuilder: (context, index) {
                var time = allTimeSlot[index];
                var isFull = occupiedSlots.contains(
                  time,
                ); //ตรวจสอบเวลา time อยู่ในรายการที่จองหรือไม่
                var isSelected = selectedTime == time;

                return GestureDetector(
                  onTap: isFull
                      ? null
                      : () => setState(() {
                          selectedTime = time;
                        }),
                  child: Container(
                    decoration: BoxDecoration(
                      color: isFull
                          ? Colors.grey
                          : (isSelected ? Colors.blue : Colors.white),
                      border: Border.all(
                        color: isSelected ? Colors.blue : Colors.white,
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    alignment: Alignment.center,
                    child: Text(time),
                  ),
                );
              },
            ),
            //4. ปุ่มยืนยันการจอง
            Padding(
              padding: EdgeInsets.all(24),
              child: SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    if (selectedService == null || selectedTime == null) {
                      showDialog(
                        context: context,
                        builder: (BuildContext context) {
                          return AlertDialog(
                            title: Text('แจ้งเตือน'),
                            content: Text('กรุณากรอกข้อมูลให้ครบถ้วน'),
                            actions: [
                              TextButton(
                                onPressed: () {
                                  Navigator.of(context).pop();
                                },
                                child: Text('ตกลง'),
                              ),
                            ],
                          );
                        },
                      );
                    } else {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => HandleBookingPage(
                            argDate: selectedDay,
                            argService: selectedService!,
                            argTime: selectedTime!,
                          ),
                        ),
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(12),
                    ),
                  ),
                  child: Text('ยืนยันการจอง'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
