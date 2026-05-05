import 'package:base_2d3d_kit/models/home_session_model.dart';
import 'package:base_2d3d_kit/presentations/screens/home/widgets/session_card.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class HomeSessionsList extends StatelessWidget {
  HomeSessionsList({super.key});

  final List<HomeSessionModel> sessions = [
    HomeSessionModel(
      id: 1,
      betTime: "12:01 PM",
      betTimeStr: "12:01 PM",
      closTime: "12:30 PM",
      betDate: "27 Sep 2025",
      nextSessionDate: "27 Sep 2025",
      luckyNumber: "60",
      status: "CLOSED",
      set: "1,464.44",
      value: "1,786.88",
    ),
    HomeSessionModel(
      id: 2,
      betTime: "9:30 AM",
      betTimeStr: "9:30 AM",
      closTime: "10:00 AM",
      betDate: "27 Sep 2025",
      nextSessionDate: "27 Sep 2025",
      luckyNumber: "60",
      status: "CLOSED",
      set: "1,464.44",
      value: "1,786.88",
    ),
    HomeSessionModel(
      id: 3,
      betTime: "12:06 PM",
      betTimeStr: "12:06 PM",
      closTime: "01:00 PM",
      betDate: "27 Sep 2025",
      nextSessionDate: "27 Sep 2025",
      luckyNumber: "60",
      status: "CLOSED",
      set: "",
      value: null,
    ),
    HomeSessionModel(
      id: 4,
      betTime: "1 Apr 2026",
      betTimeStr: "1 Apr 2026",
      closTime: "04:00 PM",
      betDate: "01 Apr 2026",
      nextSessionDate: "02 Apr 2026",
      luckyNumber: "603",
      status: "OPEN",
      set: "",
      value: null,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final appTextTheme = Theme.of(context).textTheme;

    DateTime now = DateTime.now();

    String formattedDate = DateFormat('dd MMM yyyy').format(now);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 12),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            formattedDate,
            textAlign: TextAlign.start,
            style: appTextTheme.labelLarge?.copyWith(
              fontFamily: GoogleFonts.poppins().fontFamily,
            ),
          ),
        ),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: sessions.length,
          itemBuilder: (context, index) => SessionCard(data: sessions[index]),
        ),
      ],
    );
  }
}
