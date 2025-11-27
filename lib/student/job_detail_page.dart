import 'package:flutter/material.dart';

class JobDetailPage extends StatelessWidget {
  final Map<String, dynamic> job;
  const JobDetailPage({super.key, required this.job});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(job['company']),
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Column(
                      children: [
                        CircleAvatar(
                          radius: 40,
                          // ignore: deprecated_member_use
                          backgroundColor: (job['color'] as Color).withOpacity(
                            0.1,
                          ),
                          child: Icon(
                            Icons.business,
                            size: 40,
                            color: job['color'],
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          job['role'],
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          job['loc'],
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 32),
                  _DetailSection(
                    title: "Description",
                    content:
                        "We are looking for a passionate ${job['role']} to join our dynamic team. You will work on cutting-edge technologies.",
                  ),
                  const SizedBox(height: 20),
                  const _DetailSection(
                    title: "Requirements",
                    content:
                        "• Strong knowledge of CS fundamentals\n• 1+ Project experience\n• Good communication skills",
                  ),
                  const SizedBox(height: 20),
                  const _DetailSection(
                    title: "Package",
                    content: "Annual CTC: 12 LPA\nVariable: 10%",
                  ),
                ],
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, -4),
                ),
              ],
            ),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Application Submitted Successfully!"),
                    ),
                  );
                },
                child: const Text(
                  "APPLY FOR JOB",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DetailSection extends StatelessWidget {
  final String title;
  final String content;
  const _DetailSection({required this.title, required this.content});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Text(
          content,
          style: TextStyle(fontSize: 15, color: Colors.grey[800], height: 1.5),
        ),
      ],
    );
  }
}
