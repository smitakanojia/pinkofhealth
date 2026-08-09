import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';

class AddTaskScreen extends StatefulWidget {
  const AddTaskScreen({super.key});

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  String _selectedRepeat = 'Daily';
  final _nameController = TextEditingController();
  final _medicineController = TextEditingController();
  final _descController = TextEditingController();
  TimeOfDay? _selectedTime;

  final List<String> _repeatOptions = ['Once', 'Daily', 'Weekly', 'Monthly'];

  @override
  void dispose() {
    _nameController.dispose();
    _medicineController.dispose();
    _descController.dispose();
    super.dispose();
  }

  Future<void> _pickTime() async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(primary: AppTheme.primary),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) setState(() => _selectedTime = picked);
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
            const Text('Add Task', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
            Text('PINKOFHEALTH',
                style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: AppTheme.primary, letterSpacing: 1)),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(color: AppTheme.pinkSoft, borderRadius: BorderRadius.circular(10)),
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
            const SizedBox(height: 16),
            // Category selector
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppTheme.pinkSoft,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.medical_information_rounded, color: AppTheme.primary, size: 20),
                  ),
                  const SizedBox(width: 12),
                  const Text('Prescription',
                      style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: AppTheme.textDark)),
                  const Spacer(),
                  const Icon(Icons.keyboard_arrow_down_rounded, color: AppTheme.textLight),
                ],
              ),
            ),
            const SizedBox(height: 22),
            _buildLabel("Family member's Name"),
            const SizedBox(height: 8),
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(hintText: "Enter your family member's name"),
            ),
            const SizedBox(height: 18),
            _buildLabel('Medicine Name'),
            const SizedBox(height: 8),
            TextField(
              controller: _medicineController,
              decoration: const InputDecoration(hintText: 'Enter medicine name'),
            ),
            const SizedBox(height: 18),
            _buildLabel('Description'),
            const SizedBox(height: 8),
            TextField(
              controller: _descController,
              decoration: const InputDecoration(hintText: 'Max. 20 words'),
              maxLines: 1,
            ),
            const SizedBox(height: 18),
            _buildLabel('Time'),
            const SizedBox(height: 8),
            GestureDetector(
              onTap: _pickTime,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  _selectedTime != null ? _selectedTime!.format(context) : 'Time scheduled',
                  style: TextStyle(
                    color: _selectedTime != null ? AppTheme.textDark : AppTheme.textLight,
                    fontSize: 14,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 18),
            _buildLabel('Repeat'),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(30),
              ),
              child: Row(
                children: _repeatOptions.map((option) {
                  final bool isSelected = _selectedRepeat == option;
                  return Expanded(
                    child: GestureDetector(
                      onTap: () => setState(() => _selectedRepeat = option),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        decoration: BoxDecoration(
                          color: isSelected ? AppTheme.primary : Colors.transparent,
                          borderRadius: BorderRadius.circular(26),
                        ),
                        child: Center(
                          child: Text(
                            option,
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                              color: isSelected ? Colors.white : AppTheme.textMedium,
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 36),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Task added successfully!'),
                      backgroundColor: AppTheme.primary,
                    ),
                  );
                  Navigator.pop(context);
                },
                child: const Text('Add Task'),
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Text(
      text,
      style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppTheme.textDark),
    );
  }
}
