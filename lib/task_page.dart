import 'package:flutter/material.dart';

import 'add_page.dart';
import 'login_page.dart';
import 'widgets.dart';

// ==========================================
// 3. TASK LIST SCREEN
// ==========================================
class TaskListScreen extends StatelessWidget {
  const TaskListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // Yellow Header
          Container(
            padding: const EdgeInsets.only(top: 60, left: 24, right: 24, bottom: 32),
            decoration: const BoxDecoration(
              color: Color(0xFFFFD600),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(0), // Kept flat based on the new image exactly
                bottomRight: Radius.circular(0),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          'Welcome back',
                          style: TextStyle(color: Colors.black87, fontSize: 14, fontWeight: FontWeight.w500),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'My Tasks',
                          style: TextStyle(
                              fontSize: 32,
                              fontWeight: FontWeight.w900,
                              color: Color(0xFF2D3142)),
                        ),
                      ],
                    ),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.05),
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.black12)
                      ),
                      child: IconButton(
                        icon: const Icon(Icons.logout, color: Color(0xFF2D3142)),
                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (context) => const LoginScreen()),
                          );
                        },
                      ),
                    )
                  ],
                ),
                const SizedBox(height: 24),
                // Search Bar
                TextField(
                  decoration: InputDecoration(
                    hintText: 'Search tasks',
                    hintStyle: const TextStyle(color: Colors.black54),
                    prefixIcon: const Icon(Icons.search, color: Colors.black54),
                    filled: true,
                    fillColor: Colors.black.withValues(alpha: 0.06),
                    contentPadding: const EdgeInsets.symmetric(vertical: 0),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: BorderSide.none,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: BorderSide.none,
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: const BorderSide(color: Colors.black26, width: 1),
                    ),
                  ),
                ),
              ],
            ),
          ),
          
          // Task List Body
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.all(24),
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: const [
                          Text(
                            'Upcoming',
                            style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: Color(0xFF2D3142)),
                          ),
                          Text(
                            '5 tasks',
                            style: TextStyle(color: Colors.black54, fontSize: 14, fontWeight: FontWeight.w500),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      const TaskCard(
                        title: 'Review project prop...',
                        date: 'Today, 10:00 AM',
                        priority: 'High',
                        priorityColor: Color(0xFFFFE5E5),
                        priorityTextColor: Color(0xFFD32F2F),
                        isCompleted: false,
                      ),
                      const TaskCard(
                        title: 'Email the design team',
                        date: 'Today, 2:00 PM',
                        priority: 'Medium',
                        priorityColor: Color(0xFFFFF3C4),
                        priorityTextColor: Color(0xFFE65100),
                        isCompleted: true,
                      ),
                      const TaskCard(
                        title: 'Buy groceries',
                        date: 'Tomorrow, 9:00 AM',
                        priority: 'Low',
                        priorityColor: Color(0xFFF0F0F0),
                        priorityTextColor: Colors.black54,
                        isCompleted: false,
                      ),
                      const TaskCard(
                        title: 'Plan weekend trip',
                        date: 'Sat, 11:00 AM',
                        priority: 'Medium',
                        priorityColor: Color(0xFFFFF3C4),
                        priorityTextColor: Color(0xFFE65100),
                        isCompleted: false,
                      ),
                      const TaskCard(
                        title: 'Call the dentist',
                        date: 'Mon, 4:00 PM',
                        priority: 'High',
                        priorityColor: Color(0xFFFFE5E5),
                        priorityTextColor: Color(0xFFD32F2F),
                        isCompleted: false,
                      ),
                      const SizedBox(height: 60), // Space for FAB
                    ],
                  ),
                ),
                
                // Visual Scrollbar Mockup from Design
                Container(
                  width: 24,
                  padding: const EdgeInsets.only(top: 24, bottom: 24, right: 8),
                  child: Column(
                    children: [
                      const Icon(Icons.arrow_drop_up, color: Colors.black45),
                      Expanded(
                        child: Container(
                          margin: const EdgeInsets.symmetric(vertical: 4),
                          width: 6,
                          decoration: BoxDecoration(
                            color: Colors.black26,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          alignment: Alignment.topCenter,
                          child: Container(
                            height: 100,
                            decoration: BoxDecoration(
                              color: Colors.black45,
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                      ),
                      const Icon(Icons.arrow_drop_down, color: Colors.black45),
                    ],
                  ),
                )
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFFFFD600),
        elevation: 4,
        shape: const CircleBorder(),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AddTaskScreen()),
          );
        },
        child: const Icon(Icons.add, color: Colors.black87, size: 32),
      ),
    );
  }
}