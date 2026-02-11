import 'package:flutter/material.dart';

class NoticesPage extends StatelessWidget {
  const NoticesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        centerTitle: false,
        title: const Text(
          "Notice",
          style: TextStyle(
            color: Color(0xFF1A1C1E),
            fontWeight: FontWeight.w800,
            fontSize: 24,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.filter_list_rounded, color: Colors.black87),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        children: const [
          _NoticeCard(
            title: "Mid-Sem Exams Schedule",
            desc:
                "The comprehensive timetable for the Spring semester is now out. Exams start 15th March.",
            date: "2h ago",
            tag: "Important",
            tagColor: Colors.redAccent,
            icon: Icons.assignment_late_rounded,
          ),
          _NoticeCard(
            title: "Friday Holiday",
            desc:
                "The college will remain closed this Friday in observance of the public holiday.",
            date: "5h ago",
            tag: "General",
            tagColor: Colors.blueAccent,
            icon: Icons.celebration_rounded,
          ),
          _NoticeCard(
            title: "Tech Fest 2024",
            desc:
                "Registrations for 'Hack-IT' are now open. Visit the student portal to sign up your team.",
            date: "Yesterday",
            tag: "Event",
            tagColor: Colors.purpleAccent,
            icon: Icons.rocket_launch_rounded,
          ),
          _NoticeCard(
            title: "Library Maintenance",
            desc:
                "The digital resource section will be offline from 10 PM to 2 AM for server upgrades.",
            date: "2 days ago",
            tag: "Maintenance",
            tagColor: Colors.orangeAccent,
            icon: Icons.build_circle_rounded,
          ),
          _NoticeCard(
            title: "Guest Lecture: AI Ethics",
            desc:
                "Join Dr. Sarah Jenkins in the Main Auditorium for a talk on the future of LLMs.",
            date: "3 days ago",
            tag: "Seminar",
            tagColor: Colors.teal,
            icon: Icons.mic_external_on_rounded,
          ),
        ],
      ),
    );
  }
}

class _NoticeCard extends StatelessWidget {
  final String title, desc, date, tag;
  final Color tagColor;
  final IconData icon;

  const _NoticeCard({
    required this.title,
    required this.desc,
    required this.date,
    required this.tag,
    required this.tagColor,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Left accent border
              Container(width: 6, color: tagColor),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _Tag(text: tag, color: tagColor),
                          Text(
                            date,
                            style: const TextStyle(
                              color: Colors.grey,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Icon(icon, size: 20, color: const Color(0xFF1F5FD9)),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              title,
                              style: const TextStyle(
                                fontWeight: FontWeight.w800,
                                fontSize: 17,
                                color: Color(0xFF1A1C1E),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        desc,
                        style: TextStyle(
                          color: Colors.blueGrey.shade600,
                          height: 1.4,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Tag extends StatelessWidget {
  final String text;
  final Color color;

  const _Tag({required this.text, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        text.toUpperCase(),
        style: TextStyle(
          color: color,
          fontSize: 10,
          fontWeight: FontWeight.w900,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}
