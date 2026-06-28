import 'package:flutter/material.dart';

import 'edit_page.dart';

class AppLogo extends StatelessWidget {
  final IconData icon;
  const AppLogo({super.key, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFFFFD600),
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFFFD600).withValues(alpha: 0.4),
            blurRadius: 15,
            offset: const Offset(0, 8),
          )
        ],
      ),
      child: Icon(icon, size: 40, color: const Color(0xFF2D3142)),
    );
  }
}

class TaskCard extends StatelessWidget {
  final String title;
  final String date;
  final String priority;
  final Color priorityColor;
  final Color priorityTextColor;
  final bool isCompleted;

  const TaskCard({
    super.key,
    required this.title,
    required this.date,
    required this.priority,
    required this.priorityColor,
    required this.priorityTextColor,
    required this.isCompleted,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.black.withValues(alpha: 0.08)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 2.0),
            child: Icon(
              isCompleted ? Icons.check_box : Icons.circle_outlined,
              color: isCompleted ? const Color(0xFFFFD600) : Colors.black26,
              size: 28,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    decoration: isCompleted ? TextDecoration.lineThrough : null,
                    color: isCompleted ? Colors.black45 : const Color(0xFF2D3142),
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    const Icon(Icons.calendar_today_outlined, size: 14, color: Colors.black45),
                    const SizedBox(width: 6),
                    Text(
                      date,
                      style: const TextStyle(fontSize: 12, color: Colors.black54, fontWeight: FontWeight.w500),
                    ),
                    const SizedBox(width: 12),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: priorityColor,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        priority,
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w800,
                          color: priorityTextColor,
                        ),
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const EditTaskScreen()),
                  );
                },
                child: const Icon(Icons.edit_outlined, size: 22, color: Colors.black45),
              ),
              const SizedBox(height: 16),
              const Icon(Icons.delete_outline, size: 22, color: Colors.black45),
            ],
          )
        ],
      ),
    );
  }
}

class TaskPriorityChip extends StatelessWidget {
  final String label;
  final Color color;
  final Color textColor;
  final bool isSelected;

  const TaskPriorityChip({
    super.key,
    required this.label,
    required this.color,
    required this.textColor,
    this.isSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected ? color : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: isSelected ? Colors.transparent : Colors.black12),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: isSelected ? textColor : Colors.black54,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
