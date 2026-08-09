import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import 'login_screen.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _seniorMode = true;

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
            const Text('Settings', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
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
            const SizedBox(height: 8),
            // Senior Mode toggle
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: _seniorMode ? AppTheme.pinkSoft : Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: _seniorMode ? AppTheme.pinkMedium : Colors.transparent,
                ),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: _seniorMode ? AppTheme.primary.withOpacity(0.1) : AppTheme.background,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(Icons.remove_red_eye_rounded,
                        color: _seniorMode ? AppTheme.primary : AppTheme.textLight, size: 20),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text('Senior Mode',
                            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppTheme.textDark)),
                        SizedBox(height: 2),
                        Text('Bigger buttons and simplified navigation for easier use.',
                            style: TextStyle(fontSize: 12, color: AppTheme.textMedium)),
                      ],
                    ),
                  ),
                  Switch(
                    value: _seniorMode,
                    onChanged: (v) => setState(() => _seniorMode = v),
                    activeColor: AppTheme.primary,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            _buildSectionHeader('ACCOUNT & SAFETY'),
            const SizedBox(height: 10),
            _buildSettingsGroup([
              _SettingsItem(
                icon: Icons.person_outline_rounded,
                title: 'My Profile',
                subtitle: 'Edit personal info and Health I...',
              ),
              _SettingsItem(
                icon: Icons.people_outline_rounded,
                title: 'Trusted Contacts',
                subtitle: 'Manage family and emergency alert...',
              ),
            ]),
            const SizedBox(height: 20),
            _buildSectionHeader('PREFERENCES'),
            const SizedBox(height: 10),
            _buildSettingsGroup([
              _SettingsItem(
                icon: Icons.notifications_none_rounded,
                title: 'Notifications',
                subtitle: 'Medication and care reminders',
              ),
              _SettingsItem(
                icon: Icons.text_fields_rounded,
                title: 'Accessibility',
                subtitle: 'Large text and high contrast',
              ),
            ]),
            const SizedBox(height: 20),
            _buildSectionHeader('SUPPORT'),
            const SizedBox(height: 10),
            _buildSettingsGroup([
              _SettingsItem(
                icon: Icons.help_outline_rounded,
                title: 'Help Center',
                subtitle: '',
              ),
              _SettingsItem(
                icon: Icons.shield_outlined,
                title: 'Privacy Policy',
                subtitle: '',
              ),
            ]),
            const SizedBox(height: 24),
            // Log out
            GestureDetector(
              onTap: () {
                showDialog(
                  context: context,
                  builder: (_) => AlertDialog(
                    title: const Text('Log Out'),
                    content: const Text('Are you sure you want to log out?'),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('Cancel'),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          Navigator.of(context).pushAndRemoveUntil(
                            MaterialPageRoute(builder: (_) => const LoginScreen()),
                            (_) => false,
                          );
                        },
                        style: ElevatedButton.styleFrom(backgroundColor: AppTheme.primary),
                        child: const Text('Log Out'),
                      ),
                    ],
                  ),
                );
              },
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(color: AppTheme.pinkMedium),
                ),
                child: const Center(
                  child: Text('Log Out',
                      style: TextStyle(
                          fontSize: 16, fontWeight: FontWeight.w700, color: AppTheme.primary)),
                ),
              ),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Text(
      title,
      style: const TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w700,
          color: AppTheme.primary,
          letterSpacing: 1),
    );
  }

  Widget _buildSettingsGroup(List<_SettingsItem> items) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: items.asMap().entries.map((entry) {
          final isLast = entry.key == items.length - 1;
          return Column(
            children: [
              _buildSettingsTile(entry.value),
              if (!isLast)
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: Divider(height: 1, color: Color(0xFFF3F4F6)),
                ),
            ],
          );
        }).toList(),
      ),
    );
  }

  Widget _buildSettingsTile(_SettingsItem item) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: AppTheme.pinkSoft,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(item.icon, color: AppTheme.primary, size: 18),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.title,
                    style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppTheme.textDark)),
                if (item.subtitle.isNotEmpty)
                  Text(item.subtitle,
                      style: const TextStyle(fontSize: 12, color: AppTheme.textMedium),
                      maxLines: 1, overflow: TextOverflow.ellipsis),
              ],
            ),
          ),
          const Icon(Icons.arrow_forward_ios_rounded, size: 14, color: AppTheme.textLight),
        ],
      ),
    );
  }
}

class _SettingsItem {
  final IconData icon;
  final String title;
  final String subtitle;

  const _SettingsItem({
    required this.icon,
    required this.title,
    required this.subtitle,
  });
}
