class Booking {
  final String day;
  final String time;
  final String service;

  Booking({required this.day, required this.service, required this.time});

  //แปลง object booking เป็นข้อมูลรูปแบบ map

  Map<String, String> toMap() {
    return {'day': day, 'time': time, 'service': service};
  }

  factory Booking.formMap(Map<String, String> map) {
    return Booking(
      day: map['day']!,
      time: map['time']!,
      service: map['service']!,
    );
  }
}
