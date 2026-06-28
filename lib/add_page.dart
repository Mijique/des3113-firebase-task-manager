import 'package:flutter/material.dart';

import 'widgets.dart';

// ==========================================
// 4. ADD TASK SCREEN (Bonus for Lab Test)
// ==========================================
class AddTaskScreen extends StatelessWidget {
  const AddTaskScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFFFFD600),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF2D3142)),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Add New Task',
          style: TextStyle(color: Color(0xFF2D3142), fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Task Title',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF2D3142)),
            ),
            const SizedBox(height: 8),
            const TextField(
              decoration: InputDecoration(hintText: 'E.g., Complete Flutter Lab'),
            ),
            const SizedBox(height: 24),
            const Text(
              'Description',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF2D3142)),
            ),
            const SizedBox(height: 8),
            const TextField(
              maxLines: 4,
              decoration: InputDecoration(hintText: 'Add details here...'),
            ),
            const SizedBox(height: 24),
            const Text(
              'Priority',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF2D3142)),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                TaskPriorityChip(label: 'High', color: const Color(0xFFFFE5E5), textColor: const Color(0xFFD32F2F)),
                const SizedBox(width: 8),
                TaskPriorityChip(label: 'Medium', color: const Color(0xFFFFF3C4), textColor: const Color(0xFFE65100), isSelected: true),
                const SizedBox(width: 8),
                TaskPriorityChip(label: 'Low', color: const Color(0xFFF0F0F0), textColor: Colors.black54),
              ],
            ),
            const SizedBox(height: 48),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context); // Go back after saving
              },
              child: const Text('Save Task'),
            ),
          ],
        ),
      ),
    );
  }
}