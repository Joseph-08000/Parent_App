import 'package:flutter/material.dart';
// Ensure your imports are correct based on your file structure
import '../attendance_page.dart';
import '../timetable_page.dart';
import '../results_page.dart';
import '../notices_page.dart';
import '../student_profile_page.dart';
import '../dashboard_card.dart';

class ParentDashboard extends StatelessWidget {
  const ParentDashboard({super.key});

  static const primaryBlue = Color(0xFF1F5FD9);
  static const secondaryBlue = Color(0xFF5B8DF7);
  static const bgColor = Color(0xFFF4F6FB);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      body: Stack(
        children: [
          _buildHeader(context),
          Padding(
            padding: const EdgeInsets.only(
              top: 220,
            ), // Positions grid below header content
            child: _buildGrid(context),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      height: 280,
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [primaryBlue, secondaryBlue],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(40),
          bottomRight: Radius.circular(40),
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        "Welcome Back,",
                        style: TextStyle(color: Colors.white70, fontSize: 16),
                      ),
                      Text(
                        "Parent Portal",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  // --- APP LOGO PLACEHOLDER ---
                  Container(
                    height: 55,
                    width: 55,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 10,
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(30),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Icon(
                          Icons.school_rounded,
                          color: primaryBlue,
                          size: 30,
                        ),
                        // Replace Icon with Image.asset('assets/your_logo.png')
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 25),
              // Quick Info Banner
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Row(
                  children: const [
                    Icon(Icons.stars, color: Colors.amber, size: 20),
                    SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        "Term 2 Results have been published.",
                        style: TextStyle(color: Colors.white, fontSize: 13),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildGrid(BuildContext context) {
    return GridView.count(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      crossAxisCount: 2,
      crossAxisSpacing: 18,
      mainAxisSpacing: 18,
      physics: const BouncingScrollPhysics(),
      children: [
        DashboardCard(
          title: "Student Profile",
          icon: Icons.person_search_rounded,
          color: Colors.indigo,
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const StudentProfilePage()),
          ),
        ),
        DashboardCard(
          title: "Attendance",
          icon: Icons.pie_chart_rounded,
          color: Colors.teal,
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AttendancePage()),
          ),
        ),
        DashboardCard(
          title: "Timetable",
          icon: Icons.event_note_rounded,
          color: Colors.orange.shade800,
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const TimetablePage()),
          ),
        ),
        DashboardCard(
          title: "Results",
          icon: Icons.military_tech_rounded,
          color: Colors.purple,
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const ResultsPage()),
          ),
        ),
        DashboardCard(
          title: "Notices",
          icon: Icons.campaign_rounded,
          color: Colors.redAccent,
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const NoticesPage()),
          ),
        ),
        // A "Support" card to fill the empty space and look professional
        _buildSupportCard(),
      ],
    );
  }

  Widget _buildSupportCard() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: primaryBlue.withOpacity(0.1)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [
          Icon(Icons.help_outline_rounded, color: primaryBlue, size: 30),
          SizedBox(height: 8),
          Text(
            "Support",
            style: TextStyle(fontWeight: FontWeight.bold, color: primaryBlue),
          ),
        ],
      ),
    );
  }
}
