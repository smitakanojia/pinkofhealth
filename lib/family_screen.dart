import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../models/routine.dart';
import '../../widgets/family_avatar.dart';

class _CareLogEntry {
  final String author;
  final String role;
  final String time;
  final String category;
  final String content;
  final String avatarInitials;
  final bool isVital;

  const _CareLogEntry({
    required this.author,
    required this.role,
    required this.time,
    required this.category,
    required this.content,
    required this.avatarInitials,
    this.isVital = false,
  });
}

class FamilyScreen extends StatefulWidget {
  const FamilyScreen({super.key});

  @override
  State<FamilyScreen> createState() => _FamilyScreenState();
}

class _FamilyScreenState extends State<FamilyScreen> {
  final _messageController = TextEditingController();
  int _selectedMember = 0;

  static const List<_CareLogEntry> _logEntries = [
    _CareLogEntry(
      author: 'Asha',
      role: '',
      time: '10:45 AM',
      category: 'PHYSICAL ACTIVITY',
      content: 'Dad took his walk today – 20 mins around the park. He felt energetic!',
      avatarInitials: 'A',
    ),
    _CareLogEntry(
      author: 'Mr. Gupta',
      role: '(Pharmacist)',
      time: '09:30 AM',
      category: 'MEDICATION',
      content: 'Refilled the heart meds. Ready for pickup at the main counter.',
      avatarInitials: 'G',
    ),
    _CareLogEntry(
      author: 'Smart Sync',
      role: '',
      time: '08:15 AM',
      category: 'MORNING VITALS',
      content: '',
      avatarInitials: '♥',
      isVital: true,
    ),
  ];

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_rounded, size: 18),
          onPressed: () => Navigator.maybePop(context),
        ),
        title: Column(
          children: [
            const Text('Family Circle', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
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
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 8),
                  const Text('Active Circle',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppTheme.textDark)),
                  const SizedBox(height: 12),
                  // Family members row
                  Row(
                    children: [
                      ...FamilyMember.dummyCircle.asMap().entries.map((entry) {
                        return Padding(
                          padding: const EdgeInsets.only(right: 16),
                          child: FamilyAvatarWidget(
                            member: entry.value,
                            isSelected: entry.key == _selectedMember,
                            isActive: entry.key == 0,
                            onTap: () => setState(() => _selectedMember = entry.key),
                          ),
                        );
                      }),
                      const AddFamilyButton(),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Care Log',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppTheme.textDark)),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                        decoration: BoxDecoration(
                          color: AppTheme.pinkSoft,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Text('TODAY',
                            style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: AppTheme.primary)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  ..._logEntries.map((entry) => _buildLogEntry(entry)),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),
          // Message input
          Container(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 20),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, -2),
                ),
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _messageController,
                    decoration: InputDecoration(
                      hintText: 'Share a care update...',
                      hintStyle: const TextStyle(color: AppTheme.textLight, fontSize: 14),
                      filled: true,
                      fillColor: AppTheme.background,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                        borderSide: BorderSide.none,
                      ),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                GestureDetector(
                  onTap: () {
                    if (_messageController.text.isNotEmpty) {
                      _messageController.clear();
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Update shared!'),
                          backgroundColor: AppTheme.primary,
                        ),
                      );
                    }
                  },
                  child: Container(
                    width: 44,
                    height: 44,
                    decoration: const BoxDecoration(
                      color: AppTheme.primary,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.send_rounded, color: Colors.white, size: 18),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLogEntry(_CareLogEntry entry) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 20,
            backgroundColor: entry.isVital ? AppTheme.pinkSoft : AppTheme.pinkMedium,
            child: Text(
              entry.avatarInitials,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: entry.isVital ? AppTheme.primary : AppTheme.primary,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(entry.author,
                        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppTheme.textDark)),
                    if (entry.role.isNotEmpty)
                      Text(' ${entry.role}',
                          style: const TextStyle(fontSize: 13, color: AppTheme.textMedium)),
                    const Spacer(),
                    Text(entry.time,
                        style: const TextStyle(fontSize: 11, color: AppTheme.textLight)),
                  ],
                ),
                const SizedBox(height: 6),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            _getCategoryIcon(entry.category),
                            size: 14,
                            color: AppTheme.primary,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            entry.category,
                            style: const TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w700,
                                color: AppTheme.primary,
                                letterSpacing: 0.5),
                          ),
                        ],
                      ),
                      if (entry.isVital) ...[
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            _buildVitalItem('Blood Pressure', '120/80'),
                            const SizedBox(width: 24),
                            _buildVitalItem('Heart Rate', '72 bpm'),
                          ],
                        ),
                      ] else ...[
                        const SizedBox(height: 6),
                        Text(entry.content,
                            style: const TextStyle(fontSize: 13, color: AppTheme.textDark, height: 1.4)),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVitalItem(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 11, color: AppTheme.textMedium)),
        Text(value, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: AppTheme.textDark)),
      ],
    );
  }

  IconData _getCategoryIcon(String category) {
    switch (category) {
      case 'PHYSICAL ACTIVITY':
        return Icons.directions_walk_rounded;
      case 'MEDICATION':
        return Icons.medication_rounded;
      case 'MORNING VITALS':
        return Icons.monitor_heart_rounded;
      default:
        return Icons.info_rounded;
    }
  }
}
