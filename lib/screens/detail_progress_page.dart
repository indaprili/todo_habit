import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';

class DetailProgressPage extends StatelessWidget {
  final String title;
  final double percent;

  const DetailProgressPage({super.key, required this.title, required this.percent});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: theme.scaffoldBackgroundColor,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.chevron_left, color: colors.primary, size: 30),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          title,
          style: GoogleFonts.poppins(color: colors.primary, fontWeight: FontWeight.bold, fontSize: 20),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: 20),
        child: Column(
          children: [
            Center(
              child: CircularPercentIndicator(
                radius: 90.0, lineWidth: 18.0, percent: percent, animation: true, animationDuration: 1000,
                center: Text(
                  "${(percent * 100).toStringAsFixed(1).replaceAll('.', ',')}%",
                  style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 36, color: colors.secondary),
                ),
                progressColor: colors.secondary,
                backgroundColor: colors.tertiary,
                circularStrokeCap: CircularStrokeCap.round,
              ),
            ),
            const SizedBox(height: 40),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                children: [
                  _TimelineItem(date: "04", month: "Aug, 2025", day: "Mon", isSuccess: false, title: title, description: "Skipped due to rain.", colors: colors),
                  _TimelineItem(date: "05", month: "Aug, 2025", day: "Tue", isSuccess: true, title: title, description: "Completed activity.", colors: colors),
                  _TimelineItem(date: "06", month: "Aug, 2025", day: "Wed", isSuccess: true, title: title, description: "Completed activity.", colors: colors),
                  _TimelineItem(date: "07", month: "Aug, 2025", day: "Thu", isSuccess: true, title: title, description: "Completed activity.", isLast: true, colors: colors),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TimelineItem extends StatelessWidget {
  final String date;
  final String month;
  final String day;
  final bool isSuccess;
  final String title;
  final String description;
  final bool isLast;
  final ColorScheme colors;

  const _TimelineItem({required this.date, required this.month, required this.day, required this.isSuccess, required this.title, required this.description, required this.colors, this.isLast = false});

  @override
  Widget build(BuildContext context) {
    final successGreen = const Color(0xFF366B2B);
    final failRed = Colors.redAccent;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 60,
            child: Column(
              children: [
                Text(date, style: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.bold, color: colors.primary)),
                Text(month, textAlign: TextAlign.center, style: GoogleFonts.poppins(fontSize: 10, color: colors.primary, height: 1)),
                const SizedBox(height: 6),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
                  decoration: BoxDecoration(border: Border.all(color: colors.primary), borderRadius: BorderRadius.circular(20)),
                  child: Text(day, style: GoogleFonts.poppins(fontSize: 10, fontWeight: FontWeight.w600, color: colors.primary)),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Column(
            children: [
              Container(width: 12, height: 12, decoration: BoxDecoration(color: colors.primary, shape: BoxShape.circle)),
              Expanded(
                child: isLast 
                  ? const SizedBox() 
                  : SizedBox(width: 12, child: CustomPaint(painter: _DashedLinePainter(color: colors.outline))),
              ),
            ],
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Container(
              margin: const EdgeInsets.only(bottom: 24),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: colors.tertiary.withOpacity(0.5), borderRadius: BorderRadius.circular(16)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(isSuccess ? Icons.check_circle_outline : Icons.block, color: isSuccess ? successGreen : failRed, size: 20),
                      const SizedBox(width: 8),
                      Text(title, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 14, color: successGreen)),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(description, style: GoogleFonts.poppins(fontSize: 12, color: colors.primary, height: 1.4)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DashedLinePainter extends CustomPainter {
  final Color color;
  _DashedLinePainter({required this.color});
  @override
  void paint(Canvas canvas, Size size) {
    double dashHeight = 4, dashSpace = 4, startY = 0;
    final paint = Paint()..color = color..strokeWidth = 2;
    double centerX = size.width / 2;
    while (startY < size.height) {
      canvas.drawLine(Offset(centerX, startY), Offset(centerX, startY + dashHeight), paint);
      startY += dashHeight + dashSpace;
    }
  }
  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}