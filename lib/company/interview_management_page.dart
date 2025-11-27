import 'package:flutter/material.dart';

class InterviewManagementPage extends StatelessWidget {
  const InterviewManagementPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Interviews"),
          backgroundColor: Colors.teal,
          foregroundColor: Colors.white,
          elevation: 0,
          bottom: const TabBar(
            indicatorColor: Colors.white,
            indicatorWeight: 3,
            tabs: [Tab(text: "To Schedule"), Tab(text: "Upcoming")],
          ),
        ),
        body: TabBarView(
          children: [_buildToScheduleList(), _buildUpcomingList()],
        ),
      ),
    );
  }

  Widget _buildToScheduleList() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: const [
        _CandidateTile(
          name: "Alice Brown",
          role: "Data Analyst",
          action: "Schedule Now",
        ),
        _CandidateTile(
          name: "Bob Wilson",
          role: "Flutter Dev",
          action: "Schedule Now",
        ),
      ],
    );
  }

  Widget _buildUpcomingList() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _InterviewTile(
          name: "Charlie Davis",
          role: "Backend Engineer",
          time: "Tomorrow, 10:00 AM",
          type: "Technical Round",
          color: Colors.orange,
        ),
        _InterviewTile(
          name: "Diana Prince",
          role: "UI Designer",
          time: "24 Nov, 02:00 PM",
          type: "HR Round",
          color: Colors.blue,
        ),
      ],
    );
  }
}

class _CandidateTile extends StatelessWidget {
  final String name;
  final String role;
  final String action;

  const _CandidateTile({
    required this.name,
    required this.role,
    required this.action,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: const CircleAvatar(
          backgroundColor: Colors.grey,
          child: Icon(Icons.person, color: Colors.white),
        ),
        title: Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(role),
        trailing: ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.teal,
            shape: const StadiumBorder(),
          ),
          child: Text(
            action,
            style: const TextStyle(color: Colors.white, fontSize: 12),
          ),
        ),
      ),
    );
  }
}

class _InterviewTile extends StatelessWidget {
  final String name;
  final String role;
  final String time;
  final String type;
  final Color color;

  const _InterviewTile({
    required this.name,
    required this.role,
    required this.time,
    required this.type,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border(left: BorderSide(color: color, width: 4)),
        boxShadow: [
          BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 6),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                name,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  type,
                  style: TextStyle(
                    color: color,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Icon(Icons.work_outline, size: 16, color: Colors.grey[600]),
              const SizedBox(width: 4),
              Text(role, style: TextStyle(color: Colors.grey[600])),
              const SizedBox(width: 16),
              Icon(Icons.access_time, size: 16, color: Colors.grey[600]),
              const SizedBox(width: 4),
              Text(time, style: TextStyle(color: Colors.grey[600])),
            ],
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () {},
              icon: Icon(Icons.videocam, color: color),
              label: Text("Join Meeting", style: TextStyle(color: color)),
              style: OutlinedButton.styleFrom(
                side: BorderSide(color: color.withOpacity(0.5)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
