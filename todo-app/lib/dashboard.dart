import 'package:flutter/material.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  final List<Map<String, dynamic>> todos = [
    {
      "title": "Complete project proposal",
      "category": "Work",
      "priority": "High",
      "status": "In Progress",
      "due": DateTime(2025, 9, 15),
    },
    {
      "title": "Buy groceries",
      "category": "Shopping",
      "priority": "Medium",
      "status": "In Progress",
      "due": DateTime(2025, 9, 13),
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Center(
                child: Column(
                  children: [
                    Text(
                      "TaskFlow",
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: Colors.deepPurple,
                          ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "Streamline your productivity with smart task management, schedules, and priorities",
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Stats
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildStatCard("Total Tasks", todos.length.toString(), Colors.blue),
                  _buildStatCard("Completed",
                      todos.where((t) => t["status"] == "Completed").length.toString(), Colors.green),
                  _buildStatCard("In Progress",
                      todos.where((t) => t["status"] == "In Progress").length.toString(), Colors.orange),
                  _buildStatCard("Overdue",
                      todos.where((t) => (t["due"] as DateTime).isBefore(DateTime.now())).length.toString(),
                      Colors.red),
                ],
              ),
              const SizedBox(height: 20),

              // Task List
              ...todos.map((todo) => _buildTodoCard(todo)),
            ],
          ),
        ),
      ),

      // Floating Action Button to add tasks
      floatingActionButton: FloatingActionButton(
        onPressed: () => _openAddTodoDialog(context),
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildStatCard(String title, String count, Color color) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          children: [
            Text(count,
                style: TextStyle(
                    fontSize: 22, fontWeight: FontWeight.bold, color: color)),
            const SizedBox(height: 6),
            Text(title, style: TextStyle(color: color, fontSize: 14)),
          ],
        ),
      ),
    );
  }

  /// ✅ Only one version of _buildTodoCard now (with edit & delete)
  Widget _buildTodoCard(Map<String, dynamic> todo) {
    final dueDate = todo["due"] as DateTime;
    final isOverdue = dueDate.isBefore(DateTime.now());
    final dueText = "${dueDate.day}/${dueDate.month}/${dueDate.year}";

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: CircleAvatar(
                backgroundColor: Colors.deepPurple[100],
                child: const Icon(Icons.task, color: Colors.deepPurple),
              ),
              title: Text(todo["title"],
                  style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(
                "${todo["category"]} • Priority: ${todo["priority"]}",
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: const Icon(Icons.edit, color: Colors.blue),
                    onPressed: () => _openEditTodoDialog(context, todo),
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () {
                      setState(() {
                        todos.remove(todo);
                      });
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.calendar_today, size: 16, color: Colors.grey),
                const SizedBox(width: 6),
                Text(
                  "Due: $dueText",
                  style: TextStyle(
                    fontSize: 13,
                    color: isOverdue ? Colors.red : Colors.black87,
                    fontWeight: isOverdue ? FontWeight.bold : FontWeight.normal,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // 🔹 Dialog to add new tasks with category, priority & due date
  void _openAddTodoDialog(BuildContext context) {
    final titleController = TextEditingController();
    String category = "General";
    String priority = "Medium";
    DateTime? dueDate;

    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          title: const Text("Add New Todo"),
          content: StatefulBuilder(
            builder: (ctx, setState) {
              return SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: titleController,
                      decoration: const InputDecoration(
                        labelText: "Task Title",
                      ),
                    ),
                    const SizedBox(height: 12),

                    DropdownButtonFormField<String>(
                      value: category,
                      decoration: const InputDecoration(labelText: "Category"),
                      items: ["General", "Work", "Shopping", "Learning", "Health"]
                          .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                          .toList(),
                      onChanged: (val) => setState(() => category = val!),
                    ),
                    const SizedBox(height: 12),

                    DropdownButtonFormField<String>(
                      value: priority,
                      decoration: const InputDecoration(labelText: "Priority"),
                      items: ["Low", "Medium", "High"]
                          .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                          .toList(),
                      onChanged: (val) => setState(() => priority = val!),
                    ),
                    const SizedBox(height: 12),

                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            dueDate == null
                                ? "Pick Due Date"
                                : "Due: ${dueDate!.day}/${dueDate!.month}/${dueDate!.year}",
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.calendar_today),
                          onPressed: () async {
                            final picked = await showDatePicker(
                              context: context,
                              initialDate: DateTime.now(),
                              firstDate: DateTime.now(),
                              lastDate: DateTime(2100),
                            );
                            if (picked != null) {
                              setState(() {
                                dueDate = picked;
                              });
                            }
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () {
                if (titleController.text.isEmpty || dueDate == null) return;
                setState(() {
                  todos.add({
                    "title": titleController.text,
                    "category": category,
                    "priority": priority,
                    "status": "In Progress",
                    "due": dueDate!,
                  });
                });
                Navigator.pop(ctx);
              },
              child: const Text("Add"),
            ),
          ],
        );
      },
    );
  }

  // 🔹 Dialog to edit an existing task
  void _openEditTodoDialog(BuildContext context, Map<String, dynamic> todo) {
    final titleController = TextEditingController(text: todo["title"]);
    String category = todo["category"];
    String priority = todo["priority"];
    DateTime? dueDate = todo["due"];

    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          title: const Text("Edit Todo"),
          content: StatefulBuilder(
            builder: (ctx, setState) {
              return SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: titleController,
                      decoration: const InputDecoration(
                        labelText: "Task Title",
                      ),
                    ),
                    const SizedBox(height: 12),

                    DropdownButtonFormField<String>(
                      value: category,
                      decoration: const InputDecoration(labelText: "Category"),
                      items: ["General", "Work", "Shopping", "Learning", "Health"]
                          .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                          .toList(),
                      onChanged: (val) => setState(() => category = val!),
                    ),
                    const SizedBox(height: 12),

                    DropdownButtonFormField<String>(
                      value: priority,
                      decoration: const InputDecoration(labelText: "Priority"),
                      items: ["Low", "Medium", "High"]
                          .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                          .toList(),
                      onChanged: (val) => setState(() => priority = val!),
                    ),
                    const SizedBox(height: 12),

                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            dueDate == null
                                ? "Pick Due Date"
                                : "Due: ${dueDate!.day}/${dueDate!.month}/${dueDate!.year}",
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.calendar_today),
                          onPressed: () async {
                            final picked = await showDatePicker(
                              context: context,
                              initialDate: dueDate ?? DateTime.now(),
                              firstDate: DateTime.now(),
                              lastDate: DateTime(2100),
                            );
                            if (picked != null) {
                              setState(() {
                                dueDate = picked;
                              });
                            }
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () {
                if (titleController.text.isEmpty || dueDate == null) return;
                setState(() {
                  todo["title"] = titleController.text;
                  todo["category"] = category;
                  todo["priority"] = priority;
                  todo["due"] = dueDate!;
                });
                Navigator.pop(ctx);
              },
              child: const Text("Save"),
            ),
          ],
        );
      },
    );
  }
}