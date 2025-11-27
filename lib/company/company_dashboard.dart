import 'package:flutter/material.dart';
import 'post_job_page.dart';
import 'manage_applicants_page.dart';
import 'interview_management_page.dart';
import 'announcement_posting_page.dart';

class CompanyDashboard extends StatefulWidget {
  const CompanyDashboard({super.key});

  @override
  State<CompanyDashboard> createState() => _CompanyDashboardState();
}

class _CompanyDashboardState extends State<CompanyDashboard> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    const ManageApplicantsPage(), // Home is Applicants
    const InterviewManagementPage(),
    const AnnouncementPostingPage(),
  ];

  @override
  Widget build(BuildContext context) {
    // Ensure Teal Theme persists
    return Theme(
      data: Theme.of(context).copyWith(
        primaryColor: Colors.teal,
        colorScheme: ColorScheme.fromSwatch(primarySwatch: Colors.teal),
      ),
      child: Scaffold(
        body: _pages[_selectedIndex],
        floatingActionButton:
            _selectedIndex == 0
                ? FloatingActionButton.extended(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const PostJobPage()),
                    );
                  },
                  backgroundColor: Colors.teal,
                  icon: const Icon(Icons.add, color: Colors.white),
                  label: const Text(
                    "Post Job",
                    style: TextStyle(color: Colors.white),
                  ),
                )
                : null,
        bottomNavigationBar: NavigationBar(
          selectedIndex: _selectedIndex,
          onDestinationSelected:
              (index) => setState(() => _selectedIndex = index),
          backgroundColor: Colors.white,
          indicatorColor: Colors.teal.withOpacity(0.2),
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.people_outline),
              selectedIcon: Icon(Icons.people, color: Colors.teal),
              label: 'Applicants',
            ),
            NavigationDestination(
              icon: Icon(Icons.calendar_today_outlined),
              selectedIcon: Icon(Icons.calendar_today, color: Colors.teal),
              label: 'Interviews',
            ),
            NavigationDestination(
              icon: Icon(Icons.campaign_outlined),
              selectedIcon: Icon(Icons.campaign, color: Colors.teal),
              label: 'Announce',
            ),
          ],
        ),
      ),
    );
  }
}
