import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../models/routine.dart';
import 'routine_schedule_screen.dart';

class RoutineScreen extends StatelessWidget {
  const RoutineScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        leading: GestureDetector(
          onTap: () => Navigator.maybePop(context),
          child: const Icon(Icons.arrow_back_ios_rounded, size: 18),
        ),
        title: Column(
          children: [
            const Text('Routine', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
            Text('PINKOFHEALTH',
                style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: AppTheme.primary, letterSpacing: 1)),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppTheme.pinkSoft,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(Icons.medical_services_outlined, color: AppTheme.primary, size: 20),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 8),
            // My Schedule
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('My Schedule', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: AppTheme.textDark)),
                GestureDetector(
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const RoutineScheduleScreen(isForDad: false))),
                  child: const Text('View All', style: TextStyle(color: AppTheme.primary, fontWeight: FontWeight.w600, fontSize: 13)),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: RoutineTask.dummyAshaTasks.asMap().entries.map((entry) {
                  final task = entry.value;
                  final isLast = entry.key == RoutineTask.dummyAshaTasks.length - 1;
                  return _buildTimelineItem(task, isLast);
                }).toList(),
              ),
            ),
            const SizedBox(height: 24),
            // Dad's Day
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Dad's Day", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: AppTheme.textDark)),
                GestureDetector(
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const RoutineScheduleScreen(isForDad: true))),
                  child: const Text('View All', style: TextStyle(color: AppTheme.primary, fontWeight: FontWeight.w600, fontSize: 13)),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: RoutineTask.dummyDadTasks.asMap().entries.map((entry) {
                  final task = entry.value;
                  final isLast = entry.key == RoutineTask.dummyDadTasks.length - 1;
                  return _buildDadTimelineItem(task, isLast);
                }).toList(),
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildTimelineItem(RoutineTask task, bool isLast) {
    final bool isTaken = task.status == TaskStatus.taken;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Column(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: isTaken ? AppTheme.pinkSoft : AppTheme.background,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: isTaken ? AppTheme.primary : const Color(0xFFE5E7EB),
                    width: 1.5,
                  ),
                ),
                child: Icon(
                  isTaken ? Icons.favorite_rounded : Icons.notifications_outlined,
                  color: isTaken ? AppTheme.primary : AppTheme.textLight,
                  size: 16,
                ),
              ),
              if (!isLast)
                Container(
                  width: 1.5,
                  height: 24,
                  color: const Color(0xFFE5E7EB),
                ),
            ],
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(task.medicineName,
                    style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: AppTheme.textDark)),
                const SizedBox(height: 2),
                Row(
                  children: [
                    Text(task.time, style: const TextStyle(fontSize: 12, color: AppTheme.textMedium)),
                    const Text(' • '),
                    Text(
                      isTaken ? 'Taken' : task.status == TaskStatus.upcoming ? 'Upcoming' : 'Pending',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: isTaken ? AppTheme.success : AppTheme.primary,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDadTimelineItem(RoutineTask task, bool isLast) {
    final bool isTaken = task.status == TaskStatus.taken;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Column(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: isTaken ? AppTheme.pinkSoft : AppTheme.background,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: isTaken ? AppTheme.primary : const Color(0xFFE5E7EB),
                    width: 1.5,
                  ),
                ),
                child: Icon(
                  isTaken ? Icons.favorite_rounded : Icons.timer_outlined,
                  color: isTaken ? AppTheme.primary : AppTheme.textLight,
                  size: 16,
                ),
              ),
              if (!isLast)
                Container(width: 1.5, height: 24, color: const Color(0xFFE5E7EB)),
            ],
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(task.medicineName,
                    style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: AppTheme.textDark)),
                const SizedBox(height: 2),
                Row(
                  children: [
                    Text(task.time, style: const TextStyle(fontSize: 12, color: AppTheme.textMedium)),
                    const Text(' • '),
                    Text(
                      isTaken ? 'Taken by Dad' : task.isUrgent ? 'In 2 hours' : 'Upcoming',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: isTaken ? AppTheme.success : task.isUrgent ? AppTheme.warning : AppTheme.textMedium,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          if (isTaken)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: const Color(0xFFECFDF5),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Text('DONE',
                  style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.success,
                      letterSpacing: 0.5)),
            ),
        ],
      ),
    );
  }
}
