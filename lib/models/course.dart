class Course {
  final String title;
  final String image;
  final int batch;         // ব্যাচ
  final int seatsLeft;     // সিট বাকি
  final int daysRemaining; // দিন বাকি

  const Course({
    required this.title,
    required this.image,
    required this.batch,
    required this.seatsLeft,
    required this.daysRemaining,
  });
}