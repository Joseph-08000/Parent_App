import 'package:flutter/material.dart';

class TimetablePage extends StatefulWidget {
  const TimetablePage({super.key});

  @override
  State<TimetablePage> createState() => _TimetablePageState();
}

class _TimetablePageState extends State<TimetablePage> {
  // Current selected day (0 for Mon, 1 for Tue, etc.)
  int _selectedDayIndex = 0;

  final List<String> _days = ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat"];

  // Mock data - In a real app, this would come from a database or API
  final Map<int, List<Map<String, dynamic>>> _timetableData = {
    0: [
      {
        "time": "09:00 - 10:00",
        "sub": "Data Structures",
        "room": "Room 301",
        "color": Colors.blue,
      },
      {
        "time": "10:00 - 11:00",
        "sub": "Operating Systems",
        "room": "Room 210",
        "color": Colors.green,
      },
      {
        "time": "11:15 - 12:15",
        "sub": "DBMS",
        "room": "Lab 2",
        "color": Colors.orange,
      },
    ],
    1: [
      {
        "time": "09:00 - 10:00",
        "sub": "Maths IV",
        "room": "Room 101",
        "color": Colors.purple,
      },
      {
        "time": "01:00 - 03:00",
        "sub": "AI Lab",
        "room": "Lab 5",
        "color": Colors.redAccent,
      },
    ],
    // Add other days similarly...
  };

  @override
  Widget build(BuildContext context) {
    const primaryBlue = Color(0xFF1F5FD9);

    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FB),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: primaryBlue,
        title: const Text(
          "Weekly Timetable",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new,
            color: Colors.white,
            size: 20,
          ),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        children: [
          // --- DAY SELECTOR ---
          Container(
            padding: const EdgeInsets.symmetric(vertical: 20),
            decoration: const BoxDecoration(
              color: primaryBlue,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
            ),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: List.generate(_days.length, (index) {
                  bool isSelected = _selectedDayIndex == index;
                  return GestureDetector(
                    onTap: () => setState(() => _selectedDayIndex = index),
                    child: Container(
                      margin: const EdgeInsets.only(right: 12),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 22,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? Colors.white
                            : Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Text(
                        _days[index],
                        style: TextStyle(
                          color: isSelected ? primaryBlue : Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),
          ),

          // --- TIMETABLE LIST ---
          Expanded(
            child:
                _timetableData[_selectedDayIndex] == null ||
                    _timetableData[_selectedDayIndex]!.isEmpty
                ? _buildEmptyState()
                : ListView.builder(
                    padding: const EdgeInsets.all(20),
                    itemCount: _timetableData[_selectedDayIndex]!.length,
                    itemBuilder: (context, index) {
                      final lesson = _timetableData[_selectedDayIndex]![index];
                      return _TimeCard(
                        lesson['time'],
                        lesson['sub'],
                        lesson['room'],
                        lesson['color'],
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [
          Icon(Icons.event_busy, size: 60, color: Colors.grey),
          SizedBox(height: 10),
          Text(
            "No classes scheduled for this day.",
            style: TextStyle(color: Colors.grey),
          ),
        ],
      ),
    );
  }
}

class _TimeCard extends StatelessWidget {
  final String time, subject, room;
  final Color color;

  const _TimeCard(this.time, this.subject, this.room, this.color);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: IntrinsicHeight(
        child: Row(
          children: [
            // Side Accent Bar
            Container(
              width: 6,
              decoration: BoxDecoration(
                color: color,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(20),
                  bottomLeft: Radius.circular(20),
                ),
              ),
            ),
            const SizedBox(width: 20),
            // Content
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.access_time,
                          size: 14,
                          color: Colors.grey.shade600,
                        ),
                        const SizedBox(width: 5),
                        Text(
                          time,
                          style: TextStyle(
                            color: Colors.grey.shade600,
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      subject,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 17,
                        color: Color(0xFF1A3B8A),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(
                          Icons.location_on_outlined,
                          size: 14,
                          color: Colors.grey,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          room,
                          style: const TextStyle(
                            color: Colors.grey,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            // Circular Icon Action
            Padding(
              padding: const EdgeInsets.only(right: 15),
              child: CircleAvatar(
                radius: 18,
                backgroundColor: color.withOpacity(0.1),
                child: Icon(Icons.chevron_right, color: color, size: 20),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
