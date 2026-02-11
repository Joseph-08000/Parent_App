import 'package:flutter/material.dart';

class StudentProfilePage extends StatelessWidget {
  const StudentProfilePage({super.key});

  static const primaryBlue = Color(0xFF1F5FD9);
  static const secondaryBlue = Color(0xFF5B8DF7);
  static const bgColor = Color(0xFFF4F6FB);
  static const darkText = Color(0xFF1A3B8A);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        backgroundColor: Colors.transparent, // Transparent to show background
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(colors: [primaryBlue, secondaryBlue]),
          ),
        ),
        title: const Text(
          "Student Profile",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new,
            color: Colors.white,
            size: 20,
          ),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          children: [
            _buildProfileSection(),
            const SizedBox(height: 10),
            _buildActionRow(),
            const SizedBox(height: 25),

            _buildSectionHeader("Academic Details"),
            _buildInfoCard([
              const _InfoRow(
                "Student ID",
                "20180212453",
                Icons.badge_outlined,
                Colors.blue,
              ),
              const _InfoRow("Roll Number", "23", Icons.tag, Colors.orange),
              const _InfoRow(
                "Course",
                "BCA - Sem 6",
                Icons.school_outlined,
                Colors.purple,
              ),
            ]),

            _buildSectionHeader("Personal Details"),
            _buildInfoCard([
              const _InfoRow(
                "Email",
                "janecooper@college.edu",
                Icons.email_outlined,
                Colors.redAccent,
              ),
              const _InfoRow(
                "Phone",
                "+91 98765 43210",
                Icons.phone_android_rounded,
                Colors.green,
              ),
              const _InfoRow(
                "Guardian",
                "Robert Cooper",
                Icons.family_restroom,
                Colors.indigo,
              ),
            ]),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileSection() {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [primaryBlue, secondaryBlue],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(35),
          bottomRight: Radius.circular(35),
        ),
      ),
      padding: const EdgeInsets.only(bottom: 30, top: 10),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(4),
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
            child: const CircleAvatar(
              radius: 55,
              backgroundImage: AssetImage("assets/logo1.jpeg"),
            ),
          ),
          const SizedBox(height: 15),
          const Text(
            "Jane Cooper",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const Text(
            "ID: 20180212453",
            style: TextStyle(color: Colors.white70, fontSize: 14),
          ),
        ],
      ),
    );
  }

  Widget _buildActionRow() {
    return Transform.translate(
      offset: const Offset(0, -20), // Slight lift to integrate with header
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _quickAction(Icons.call, "Call"),
          const SizedBox(width: 15),
          _quickAction(Icons.message, "Chat"),
          const SizedBox(width: 15),
          _quickAction(Icons.mail, "Email"),
        ],
      ),
    );
  }

  Widget _quickAction(IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Icon(icon, size: 18, color: primaryBlue),
          const SizedBox(width: 8),
          Text(
            label,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 12,
              color: darkText,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 8),
      child: Row(
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: darkText,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoCard(List<Widget> children) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(children: children),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color iconColor;

  const _InfoRow(this.label, this.value, this.icon, this.iconColor);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: iconColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: iconColor, size: 20),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(color: Colors.grey, fontSize: 11),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                    color: Color(0xFF2D3243),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
