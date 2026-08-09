import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../models/routine.dart';
import '../../widgets/progress_card.dart';
import '../../widgets/medication_card.dart';
import 'alarm_screen.dart';

class RoutineScheduleScreen extends StatefulWidget {
  final bool isForDad;

  const RoutineScheduleScreen({super.key, this.isForDad = true});

  @override
  State<RoutineScheduleScreen> createState() => _RoutineScheduleScreenState();
}

class _RoutineScheduleScreenState extends State<RoutineScheduleScreen> {
  late List<RoutineTask> _tasks;

  @override
  void initState() {
    super.initState();
    _tasks = List.from(widget.isForDad
        ? RoutineTask.dummyDadTasks
        : RoutineTask.dummyAshaTasks);
  }

  int get _completedCount => _tasks.where((t) => t.status == TaskStatus.taken).length;

  void _markDone(int index) {
    setState(() {
      _tasks[index] = _tasks[index].copyWith(
        status: TaskStatus.taken,
        takenAt: TimeOfDay.now().format(context),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_rounded, size: 18),
          onPressed: () => Navigator.pop(context),
        ),
        title: Column(
          children: [
            const Text('Routine', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
            Text('PINKOFHEALTH',
                style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: AppTheme.primary, letterSpacing: 1)),
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 8),
            // Journal header
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  const CircleAvatar(
                    radius: 26,
                    backgroundColor: AppTheme.pinkMedium,
                    child: Text('D', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: AppTheme.primary)),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.isForDad ? "Dad's Journal" : "My Journal",
                          style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800, color: AppTheme.textDark),
                        ),
                        const Text('Shared with Asha',
                            style: TextStyle(fontSize: 12, color: AppTheme.textMedium)),
                      ],
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      const Text('TODAY',
                          style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: AppTheme.textLight, letterSpacing: 0.5)),
                      const Text('Feb 01',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: AppTheme.textDark)),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            // Progress
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: LinearProgressCard(
                completed: _completedCount,
                total: _tasks.length,
                title: 'Daily Completion',
              ),
            ),
            const SizedBox(height: 20),
            // Task items
            ..._tasks.asMap().entries.map((entry) {
              final index = entry.key;
              final task = entry.value;
              return _buildTaskSection(context, task, index);
            }),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildTaskSection(BuildContext context, RoutineTask task, int index) {
    final bool isTaken = task.status == TaskStatus.taken;
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: isTaken ? AppTheme.primary : AppTheme.pinkSoft,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  isTaken ? Icons.check_circle_rounded : Icons.alarm_rounded,
                  color: isTaken ? Colors.white : AppTheme.primary,
                  size: 18,
                ),
              ),
              const SizedBox(width: 10),
              Text(task.time,
                  style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800, color: AppTheme.textDark)),
              const Spacer(),
              if (isTaken)
                Text('TAKEN ${task.takenAt}',
                    style: const TextStyle(
                        fontSize: 11, fontWeight: FontWeight.w700, color: AppTheme.success, letterSpacing: 0.3)),
            ],
          ),
          if (task.label.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(left: 44, top: 2),
              child: Text(
                task.label,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: task.isUrgent ? AppTheme.primary : AppTheme.primary,
                  letterSpacing: 0.5,
                ),
              ),
            ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.only(left: 44),
            child: MedicationCard(
              task: task,
              showActions: !isTaken,
              onMarkDone: () {
                _markDone(index);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => AlarmScreen(task: task),
                  ),
                );
              },
              onSkip: () {
                setState(() {
                  _tasks[index] = _tasks[index].copyWith(status: TaskStatus.skipped);
                });
              },
            ),
          ),
        ],
      ),
    );
  }
}
