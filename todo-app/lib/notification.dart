import 'package:flutter/material.dart';

class NotificationsPage extends StatelessWidget {
  const NotificationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final notifications = [
      {"task": "Submit Flutter assignment", "time": "Due Today • 8:00 PM"},
      {"task": "Buy groceries", "time": "Tomorrow • 10:00 AM"},
      {"task": "Pay electricity bill", "time": "Due in 2 days"},
      {"task": "Prepare for internship class", "time": "Friday • 9:00 AM"},
      {"task": "Workout session", "time": "Daily • 6:00 AM"},
      {"task": "Call parents", "time": "Sunday • 7:00 PM"},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Notifications"),
        centerTitle: true,
        elevation: 0,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.deepPurple, Colors.purpleAccent],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.white, Color(0xFFF3E5F5)], // light theme blend
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: notifications.length,
          itemBuilder: (context, index) {
            final item = notifications[index];
            return Card(
              elevation: 4,
              shadowColor: Colors.deepPurple.withOpacity(0.3),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: Colors.deepPurple,
                  child: const Icon(Icons.notifications_active,
                      color: Colors.white),
                ),
                title: Text(
                  item['task']!,
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, color: Colors.deepPurple),
                ),
                subtitle: Text(
                  item['time']!,
                  style: TextStyle(color: Colors.grey.shade700),
                ),
                trailing: const Icon(Icons.arrow_forward_ios,
                    size: 14, color: Colors.deepPurple),
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("Reminder: ${item['task']}"),
                      backgroundColor: Colors.deepPurple,
                    ),
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
