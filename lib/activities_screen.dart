import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';

class _ActivityItem {
  final String title;
  final IconData icon;
  final bool isEmergency;

  const _ActivityItem(this.title, this.icon, {this.isEmergency = false});
}

class ActivitiesScreen extends StatelessWidget {
  const ActivitiesScreen({super.key});

  static const List<_ActivityItem> _activities = [
    _ActivityItem('Prescriptions', Icons.medical_services_rounded),
    _ActivityItem('Pharmacist', Icons.local_pharmacy_rounded),
    _ActivityItem('Journal', Icons.edit_note_rounded),
    _ActivityItem('Meditation', Icons.self_improvement_rounded),
    _ActivityItem('Order Refills', Icons.medication_liquid_rounded),
    _ActivityItem('Vitals', Icons.monitor_heart_rounded),
    _ActivityItem('Physician', Icons.medical_information_rounded),
    _ActivityItem('Emergency', Icons.emergency_rounded, isEmergency: true),
  ];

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
            const Text('Activities', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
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
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.1,
          ),
          itemCount: _activities.length,
          itemBuilder: (context, index) {
            return _ActivityCard(item: _activities[index]);
          },
        ),
      ),
    );
  }
}

class _ActivityCard extends StatelessWidget {
  final _ActivityItem item;

  const _ActivityCard({required this.item});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (item.isEmergency) {
          showDialog(
            context: context,
            builder: (_) => AlertDialog(
              title: const Text('Emergency'),
              content: const Text('Do you want to call emergency services?'),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Cancel'),
                ),
                ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  style: ElevatedButton.styleFrom(backgroundColor: AppTheme.primary),
                  child: const Text('Call Now'),
                ),
              ],
            ),
          );
        }
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 10,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 54,
              height: 54,
              decoration: BoxDecoration(
                color: item.isEmergency
                    ? AppTheme.primary.withOpacity(0.1)
                    : AppTheme.pinkSoft,
                shape: BoxShape.circle,
              ),
              child: Icon(
                item.icon,
                color: AppTheme.primary,
                size: 26,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              item.title,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: item.isEmergency ? AppTheme.primary : AppTheme.textDark,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
