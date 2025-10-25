import 'package:flutter/material.dart';
import '../data/courses.dart';
import '../models/course.dart';

class CourseGridScreen extends StatelessWidget {
  const CourseGridScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    // Slightly taller so 4 lines + footer fit comfortably
    final tileHeight = w < 420 ? 400.0 : 420.0;

    return Scaffold(
      appBar: AppBar (title: const Text('My Assignment',
        style: TextStyle(
          color: Colors.white,
        ),
      ), backgroundColor: Colors.black,
          centerTitle: true),
      body: GridView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: courses.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          mainAxisExtent: tileHeight,
        ),
        itemBuilder: (context, i) => _CourseCard(course: courses[i]),
      ),
    );
  }
}

// English → Bangla digits
String _bn(int n) {
  const en = ['0','1','2','3','4','5','6','7','8','9'];
  const bn = ['০','১','২','৩','৪','৫','৬','৭','৮','৯'];
  return n.toString().split('').map((c) {
    final i = en.indexOf(c);
    return i == -1 ? c : bn[i];
  }).join();
}

class _CourseCard extends StatelessWidget {
  final Course course;
  const _CourseCard({required this.course});

  @override
  Widget build(BuildContext context) {
    const chipBg = Color(0xFFEAECEF);
    const chipFg = Color(0xFF4B5563);
    const footerGrey = Color(0xFFF1F2F4);

    return Material(
      elevation: 2,
      borderRadius: BorderRadius.circular(12),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => Navigator.pushNamed(
          context,
          '/details',
          arguments: {
            'title': course.title,
            'image': course.image,
            'batch': course.batch,
            'seatsLeft': course.seatsLeft,
            'daysRemaining': course.daysRemaining,
          },
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Slightly flatter banner → keeps height tidy
            AspectRatio(
              aspectRatio: 16 / 8.8,
              child: Image.asset(course.image, fit: BoxFit.cover),
            ),

            // Chips strip with thin separators
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border(
                  top: BorderSide(color: Colors.grey.shade200),
                  bottom: BorderSide(color: Colors.grey.shade200),
                ),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              child: Row(
                children: [
                  Expanded(child: _MetaChip(icon: Icons.badge_outlined,          text: 'ব্যাচ ${_bn(course.batch)}', bg: chipBg, fg: chipFg)),
                  const SizedBox(width: 6),
                  Expanded(child: _MetaChip(icon: Icons.event_seat_outlined,     text: '${_bn(course.seatsLeft)} সিট বাকি', bg: chipBg, fg: chipFg)),
                  const SizedBox(width: 6),
                  Expanded(child: _MetaChip(icon: Icons.calendar_today_outlined, text: '${_bn(course.daysRemaining)} দিন বাকি', bg: chipBg, fg: chipFg)),
                ],
              ),
            ),

            // ⭐ Bold 4-line title
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 8, 12, 0),
              child: Text(
                course.title,
                softWrap: true,
                maxLines: 4,                 // ← four lines
                overflow: TextOverflow.clip, // show full lines (no ...)
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                  height: 1.2,
                ),
              ),
            ),

            const Spacer(),

            // Footer — “বিস্তারিত দেখি”
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 8, 12, 10),
              child: Container(
                height: 40,
                decoration: BoxDecoration(
                  color: footerGrey,
                  borderRadius: BorderRadius.circular(12),
                ),
                alignment: Alignment.center,
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('বিস্তারিত দেখি'),
                    SizedBox(width: 8),
                    Icon(Icons.arrow_forward, size: 18),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MetaChip extends StatelessWidget {
  final IconData icon;
  final String text;
  final Color bg, fg;
  const _MetaChip({required this.icon, required this.text, required this.bg, required this.fg});

  @override
  Widget build(BuildContext context) {
    return FittedBox(
      fit: BoxFit.scaleDown,
      alignment: Alignment.centerLeft,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
        decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(8)),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 11, color: fg),
            const SizedBox(width: 4),
            Text(
              text,
              maxLines: 1,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                fontSize: 10.5,
                fontWeight: FontWeight.w600,
                height: 1.0,
                color: fg,
              ),
            ),
          ],
        ),
      ),
    );
  }
}