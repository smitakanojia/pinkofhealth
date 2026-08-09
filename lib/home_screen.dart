import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../models/routine.dart';
import '../../widgets/bottom_nav.dart';
import '../../widgets/progress_card.dart';
import '../../widgets/medication_card.dart';
import '../../widgets/family_avatar.dart';
import '../routine_screen.dart';
import 'family_screen.dart';
import '../settings_screen.dart';
import 'add_task_screen.dart';
import 'activities_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const _HomeBody(),
    const RoutineScreen(),
    const SizedBox(),
    const FamilyScreen(),
    const SettingsScreen(),
  ];

  void _onNavTap(int index) {
    if (index == 2) {
      Navigator.push(context, MaterialPageRoute(builder: (_) => const AddTaskScreen()));
      return;
    }
    setState(() => _currentIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex == 2 ? 0 : _currentIndex,
        children: [_screens[0], _screens[1], _screens[3], _screens[4]],
      ),
      bottomNavigationBar: BottomNav(
        currentIndex: _currentIndex,
        onTap: _onNavTap,
      ),
    );
  }
}

class _HomeBody extends StatelessWidget {
  const _HomeBody();

  @override
  Widget build(BuildContext context) {
    final upcomingTask = RoutineTask.dummyDadTasks
        .firstWhere((t) => t.status == TaskStatus.pending);

    return Scaffold(
      backgroundColor: AppTheme.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),
              // Header
              Row(
                children: [
                  const CircleAvatar(
                    radius: 24,
                    backgroundColor: AppTheme.pinkMedium,
                    child: Text('A', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppTheme.primary)),
                  ),
                  const SizedBox(width: 12),
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Good Morning', style: TextStyle(fontSize: 13, color: AppTheme.textMedium)),
                      Text('Asha ☀️', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: AppTheme.textDark)),
                      Text('Sunday, Feb 01', style: TextStyle(fontSize: 12, color: AppTheme.textMedium)),
                    ],
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(Icons.notifications_none_rounded, color: AppTheme.primary, size: 22),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              // Task alert banner
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                decoration: BoxDecoration(
                  color: AppTheme.pinkSoft,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.info_outline_rounded, color: AppTheme.primary, size: 18),
                    const SizedBox(width: 10),
                    RichText(
                      text: const TextSpan(
                        style: TextStyle(fontFamily: 'Poppins', fontSize: 13, color: AppTheme.textDark),
                        children: [
                          TextSpan(text: 'You have '),
                          TextSpan(text: '3 tasks', style: TextStyle(fontWeight: FontWeight.w700, color: AppTheme.primary)),
                          TextSpan(text: ' for Dad today.'),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              // Daily Balance
              const Text('Daily Balance', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: AppTheme.textDark)),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildBalanceItem('Rest', '8.5h', AppTheme.primary),
                              const SizedBox(height: 12),
                              _buildBalanceItem('Focus', '6.2h', AppTheme.textDark),
                              const SizedBox(height: 12),
                              _buildBalanceItem('Mood', 'High', AppTheme.pinkMedium),
                            ],
                          ),
                        ),
                        SizedBox(
                          width: 100,
                          height: 100,
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              CircularProgressIndicator(
                                value: 0.7,
                                strokeWidth: 10,
                                backgroundColor: AppTheme.pinkSoft,
                                valueColor: const AlwaysStoppedAnimation<Color>(AppTheme.primary),
                              ),
                              CircularProgressIndicator(
                                value: 0.3,
                                strokeWidth: 10,
                                backgroundColor: Colors.transparent,
                                valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF2D1B4E)),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    const Align(
                      alignment: Alignment.centerLeft,
                      child: Text('Quick Mood Check-in',
                          style: TextStyle(fontSize: 13, color: AppTheme.textMedium)),
                    ),
                    const SizedBox(height: 10),
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('😡', style: TextStyle(fontSize: 22)),
                        Text('😔', style: TextStyle(fontSize: 22)),
                        Text('😐', style: TextStyle(fontSize: 22)),
                        Text('😊', style: TextStyle(fontSize: 22)),
                        Text('😏', style: TextStyle(fontSize: 22)),
                        Text('🥰', style: TextStyle(fontSize: 22)),
                        Text('😄', style: TextStyle(fontSize: 22)),
                        Text('😎', style: TextStyle(fontSize: 22)),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              // Actions
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Actions', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: AppTheme.textDark)),
                  GestureDetector(
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ActivitiesScreen())),
                    child: const Text('View All', style: TextStyle(color: AppTheme.primary, fontWeight: FontWeight.w600, fontSize: 13)),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  _buildActionTile(context, Icons.medical_services_rounded, 'Prescriptions'),
                  const SizedBox(width: 10),
                  _buildActionTile(context, Icons.local_pharmacy_rounded, 'Pharmacist'),
                  const SizedBox(width: 10),
                  _buildActionTile(context, Icons.book_rounded, 'Journal'),
                ],
              ),
              const SizedBox(height: 20),
              // Family Circle
              const Text('Family Circle', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: AppTheme.textDark)),
              const SizedBox(height: 12),
              Row(
                children: [
                  const AddFamilyButton(),
                  const SizedBox(width: 16),
                  ...FamilyMember.dummyCircle.skip(1).map((m) => Padding(
                    padding: const EdgeInsets.only(right: 16),
                    child: FamilyAvatarWidget(
                      member: m,
                      isSelected: m.id == 'u2',
                      isActive: m.id == 'u2',
                    ),
                  )),
                ],
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBalanceItem(String label, String value, Color color) {
    return Row(
      children: [
        Container(width: 4, height: 18, decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(2))),
        const SizedBox(width: 10),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: const TextStyle(fontSize: 11, color: AppTheme.textLight)),
            Text(value, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppTheme.textDark)),
          ],
        ),
      ],
    );
  }

  Widget _buildActionTile(BuildContext context, IconData icon, String label) {
    return Expanded(
      child: GestureDetector(
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ActivitiesScreen())),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppTheme.pinkSoft,
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: AppTheme.primary, size: 20),
              ),
              const SizedBox(height: 8),
              Text(label,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: AppTheme.textDark)),
            ],
          ),
        ),
      ),
    );
  }
}
