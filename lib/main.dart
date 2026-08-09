import 'package:flutter/material.dart';

// ═══════════════════════════════════════════════════════════
// COLORS
// ═══════════════════════════════════════════════════════════
const kPrimary   = Color(0xFFFF3D6E);
const kPrimaryLt = Color(0xFFFF6B8A);
const kBg        = Color(0xFFFFF0F3);
const kDark      = Color(0xFF1A1A2E);
const kMedium    = Color(0xFF6B7280);
const kLight     = Color(0xFF9CA3AF);
const kSuccess   = Color(0xFF10B981);
const kWarning   = Color(0xFFF59E0B);
const kPinkSoft  = Color(0xFFFFE4EC);
const kPinkMed   = Color(0xFFFFB3C6);
const kWhite     = Colors.white;

// ═══════════════════════════════════════════════════════════
// MODELS
// ═══════════════════════════════════════════════════════════
class Med {
  final String id, name, dosage, time, label;
  String status; // 'pending' | 'taken' | 'skipped'
  String? note;
  Med(this.id, this.name, this.dosage, this.time,
      {this.status = 'pending', this.label = '', this.note});
}

class CareLog {
  final String sender, message, category, time;
  CareLog(this.sender, this.message, this.category, this.time);
}

// ═══════════════════════════════════════════════════════════
// GLOBAL STATE (simple, no provider needed)
// ═══════════════════════════════════════════════════════════
final List<Med> appMeds = [
  Med('1', 'Heart Medication', '1 Tablet (Aspirin)',  '8:00 AM',  status: 'taken',   label: 'MORNING DOSE'),
  Med('2', 'Vitamin D3',       '1000 IU • With lunch','1:00 PM',  status: 'pending', label: 'AFTERNOON DOSE', note: "Take this with your tea, Dad. I'll call you at noon!"),
  Med('3', 'BP Pill',          'Lisinopril 10mg',     '10:00 AM', status: 'pending', label: 'URGENT'),
];

final List<CareLog> appLogs = [
  CareLog('Asha',       'Dad took his walk today – 20 mins around the park. He felt energetic!', 'PHYSICAL ACTIVITY', '10:45 AM'),
  CareLog('Mr. Gupta',  'Refilled the heart meds. Ready for pickup at the main counter.',         'MEDICATION',        '09:30 AM'),
];

String appUserName = '';
String appUserEmail = '';
bool seniorMode = false;

// ═══════════════════════════════════════════════════════════
// ENTRY POINT
// ═══════════════════════════════════════════════════════════
void main() => runApp(const PinkApp());

class PinkApp extends StatelessWidget {
  const PinkApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'PinkofHealth',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(seedColor: kPrimary, primary: kPrimary),
      scaffoldBackgroundColor: kBg,
      appBarTheme: const AppBarTheme(
        backgroundColor: kBg, elevation: 0, centerTitle: true,
        iconTheme: IconThemeData(color: kDark),
        titleTextStyle: TextStyle(color: kDark, fontSize: 18, fontWeight: FontWeight.w700),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: kPrimary, foregroundColor: kWhite,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
          padding: const EdgeInsets.symmetric(vertical: 16),
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true, fillColor: kWhite,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: kPrimary, width: 1.5)),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        hintStyle: const TextStyle(color: kLight),
      ),
    ),
    home: const SplashScreen(),
  );
}

// ═══════════════════════════════════════════════════════════
// SPLASH SCREEN
// ═══════════════════════════════════════════════════════════
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override State<SplashScreen> createState() => _SplashState();
}
class _SplashState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 1400))..forward();
  late final Animation<double> _fade  = Tween<double>(begin: 0, end: 1).animate(CurvedAnimation(parent: _c, curve: Curves.easeIn));
  late final Animation<double> _scale = Tween<double>(begin: 0.7, end: 1).animate(CurvedAnimation(parent: _c, curve: Curves.elasticOut));

  @override void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const LoginScreen()));
    });
  }
  @override void dispose() { _c.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(colors: [Color(0xFFFFF0F3), Color(0xFFFFD6E0)], begin: Alignment.topCenter, end: Alignment.bottomCenter),
      ),
      child: SafeArea(child: Column(children: [
        Padding(
          padding: const EdgeInsets.all(24),
          child: Row(children: [
            Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: kPinkSoft, borderRadius: BorderRadius.circular(10)),
              child: const Icon(Icons.medical_services_rounded, color: kPrimary, size: 20)),
            const SizedBox(width: 8),
            const Text('PinkofHealth', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: kDark)),
          ]),
        ),
        Expanded(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          FadeTransition(opacity: _fade, child: ScaleTransition(scale: _scale,
            child: Container(width: 170, height: 170,
              decoration: BoxDecoration(shape: BoxShape.circle, color: kWhite.withOpacity(0.8)),
              child: const Center(child: Stack(alignment: Alignment.center, children: [
                Icon(Icons.favorite_rounded, size: 100, color: Color(0x33FF3D6E)),
                Icon(Icons.favorite_rounded, size: 68,  color: Color(0x66FF3D6E)),
                Icon(Icons.favorite_rounded, size: 40,  color: kPrimary),
              ])),
            ),
          )),
          const SizedBox(height: 36),
          FadeTransition(opacity: _fade,
            child: const Text('PinkofHealth', style: TextStyle(fontSize: 32, fontWeight: FontWeight.w800, color: kPrimary, letterSpacing: -0.5))),
          const SizedBox(height: 10),
          FadeTransition(opacity: _fade,
            child: const Padding(padding: EdgeInsets.symmetric(horizontal: 48),
              child: Text('Compassionate medication and care routine management for your family.',
                textAlign: TextAlign.center, style: TextStyle(fontSize: 13, color: kMedium, height: 1.5)))),
        ])),
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 0, 24, 28),
          child: FadeTransition(opacity: _fade, child: Column(children: [
            SizedBox(width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const LoginScreen())),
                child: const Text('Get Started'))),
            const SizedBox(height: 14),
            GestureDetector(
              onTap: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const LoginScreen())),
              child: const Text('I already have an account', style: TextStyle(color: kPrimary, fontWeight: FontWeight.w600, fontSize: 14))),
          ])),
        ),
      ])),
    ),
  );
}

// ═══════════════════════════════════════════════════════════
// LOGIN SCREEN
// ═══════════════════════════════════════════════════════════
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override State<LoginScreen> createState() => _LoginState();
}
class _LoginState extends State<LoginScreen> {
  bool _isSignIn = true, _obscure = true, _loading = false;
  String _role = 'family';
  final _name  = TextEditingController();
  final _email = TextEditingController();
  final _pass  = TextEditingController();

  @override void dispose() { _name.dispose(); _email.dispose(); _pass.dispose(); super.dispose(); }

  void _submit() async {
    if (_email.text.isEmpty || _pass.text.isEmpty) {
      _snack('Please fill all fields.');
      return;
    }
    if (!_isSignIn && _name.text.isEmpty) { _snack('Please enter your name.'); return; }
    setState(() => _loading = true);
    await Future.delayed(const Duration(milliseconds: 800));
    appUserName  = _isSignIn ? (_email.text.split('@')[0]) : _name.text.trim();
    appUserEmail = _email.text.trim();
    if (mounted) {
      setState(() => _loading = false);
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const HomeScreen()));
    }
  }

  void _snack(String msg) => ScaffoldMessenger.of(context)
      .showSnackBar(SnackBar(content: Text(msg), backgroundColor: kPrimary));

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: const Color(0xFFFFF5F7),
    body: SafeArea(child: SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const SizedBox(height: 48),
        RichText(text: const TextSpan(children: [
          TextSpan(text: 'Welcome to\n', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800, color: kDark, height: 1.3)),
          TextSpan(text: 'Pink',         style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800, color: kPrimary)),
          TextSpan(text: 'ofHealth',     style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800, color: kDark)),
        ])),
        const SizedBox(height: 8),
        const Text('Caring for your family starts here. Manage medications and care routines with ease.',
          style: TextStyle(fontSize: 14, color: kMedium, height: 1.5)),
        const SizedBox(height: 28),
        // Sign In / Join tabs
        Container(
          decoration: BoxDecoration(color: kWhite, borderRadius: BorderRadius.circular(30)),
          padding: const EdgeInsets.all(4),
          child: Row(children: [_tab('Sign In', true), _tab('Join', false)]),
        ),
        const SizedBox(height: 24),
        if (!_isSignIn) ...[
          _label('Full Name'),
          const SizedBox(height: 8),
          TextField(controller: _name, decoration: const InputDecoration(hintText: 'Enter your name')),
          const SizedBox(height: 14),
          _label('I am a'),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(color: kWhite, borderRadius: BorderRadius.circular(30)),
            child: Row(children: [_roleTab('Family Member', 'family'), _roleTab('Patient', 'patient')]),
          ),
          const SizedBox(height: 14),
        ],
        _label('Email Address'),
        const SizedBox(height: 8),
        TextField(controller: _email, keyboardType: TextInputType.emailAddress,
          decoration: const InputDecoration(hintText: 'Enter your email')),
        const SizedBox(height: 14),
        _label('Password'),
        const SizedBox(height: 8),
        TextField(controller: _pass, obscureText: _obscure,
          decoration: InputDecoration(
            hintText: 'Enter your password',
            suffixIcon: IconButton(
              icon: Icon(_obscure ? Icons.visibility_off : Icons.visibility, color: kLight),
              onPressed: () => setState(() => _obscure = !_obscure)),
          )),
        const SizedBox(height: 10),
        if (_isSignIn)
          const Text('Forgot your password? We can help you reset it.',
            style: TextStyle(color: kPrimary, fontSize: 13, decoration: TextDecoration.underline, decorationColor: kPrimary)),
        const SizedBox(height: 28),
        SizedBox(width: double.infinity,
          child: ElevatedButton(
            onPressed: _loading ? null : _submit,
            child: _loading
                ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(color: kWhite, strokeWidth: 2))
                : Text(_isSignIn ? 'Sign In' : 'Create Account'))),
        const SizedBox(height: 20),
        const Row(children: [
          Expanded(child: Divider()),
          Padding(padding: EdgeInsets.symmetric(horizontal: 12),
            child: Text('or continue with', style: TextStyle(color: kLight, fontSize: 13))),
          Expanded(child: Divider()),
        ]),
        const SizedBox(height: 12),
        OutlinedButton.icon(
          onPressed: _submit,
          icon: const Icon(Icons.phone_android, color: kPrimary),
          label: const Text('Sign in with Phone Number', style: TextStyle(color: kDark, fontWeight: FontWeight.w600, fontSize: 15)),
          style: OutlinedButton.styleFrom(
            minimumSize: const Size(double.infinity, 52),
            side: const BorderSide(color: Color(0xFFE5E7EB)),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)))),
        const SizedBox(height: 24),
        const Center(child: Text('By continuing, you agree to our Terms of Service and Privacy Policy.',
          textAlign: TextAlign.center, style: TextStyle(color: kLight, fontSize: 12))),
        const SizedBox(height: 24),
      ]),
    )),
  );

  Widget _label(String t) => Text(t, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: kDark));

  Widget _tab(String label, bool forSignIn) {
    final bool active = _isSignIn == forSignIn;
    return Expanded(child: GestureDetector(
      onTap: () => setState(() => _isSignIn = forSignIn),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: active ? kWhite : Colors.transparent,
          borderRadius: BorderRadius.circular(26),
          boxShadow: active ? [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8)] : []),
        child: Center(child: Text(label, style: TextStyle(
          fontSize: 14, fontWeight: active ? FontWeight.w700 : FontWeight.w500,
          color: active ? kPrimary : kMedium))),
      ),
    ));
  }

  Widget _roleTab(String label, String value) {
    final bool active = _role == value;
    return Expanded(child: GestureDetector(
      onTap: () => setState(() => _role = value),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: active ? kPrimary : Colors.transparent,
          borderRadius: BorderRadius.circular(26)),
        child: Center(child: Text(label, style: TextStyle(
          fontSize: 13, fontWeight: active ? FontWeight.w700 : FontWeight.w500,
          color: active ? kWhite : kMedium))),
      ),
    ));
  }
}

// ═══════════════════════════════════════════════════════════
// HOME SHELL  (bottom nav + pages)
// ═══════════════════════════════════════════════════════════
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override State<HomeScreen> createState() => _HomeState();
}
class _HomeState extends State<HomeScreen> {
  int _idx = 0;

  void _nav(int i) {
    if (i == 2) {
      Navigator.push(context, MaterialPageRoute(
        builder: (_) => AddTaskScreen(onAdd: (m) => setState(() => appMeds.add(m))))).then((_) => setState(() {}));
      return;
    }
    setState(() => _idx = i > 2 ? i - 1 : i);
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomeBody(onRefresh: () => setState(() {})),
      RoutinePage(onRefresh: () => setState(() {})),
      FamilyPage(onRefresh: () => setState(() {})),
      SettingsPage(onRefresh: () => setState(() {})),
    ];
    return Scaffold(
      body: IndexedStack(index: _idx, children: pages),
      bottomNavigationBar: _BottomNav(currentIndex: _idx, onTap: _nav),
    );
  }
}

// ── Bottom Nav ────────────────────────────────────────────
class _BottomNav extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;
  const _BottomNav({required this.currentIndex, required this.onTap});

  @override
  Widget build(BuildContext context) => Container(
    decoration: BoxDecoration(color: kWhite,
      boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 20, offset: const Offset(0, -4))]),
    child: SafeArea(child: SizedBox(height: 70, child: Stack(alignment: Alignment.center, children: [
      Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
        _item(Icons.home_rounded,      'Home',     0),
        _item(Icons.bar_chart_rounded, 'Routine',  1),
        const SizedBox(width: 60),
        _item(Icons.people_alt_rounded,'Family',   3),
        _item(Icons.settings_rounded,  'Settings', 4),
      ]),
      GestureDetector(onTap: () => onTap(2),
        child: Container(width: 56, height: 56,
          decoration: BoxDecoration(color: kPrimary, shape: BoxShape.circle,
            boxShadow: [BoxShadow(color: kPrimary.withOpacity(0.4), blurRadius: 12, offset: const Offset(0, 4))]),
          child: const Icon(Icons.add, color: kWhite, size: 28))),
    ]))),
  );

  Widget _item(IconData icon, String label, int idx) {
    final bool sel = (idx > 2 ? idx - 1 : idx) == currentIndex;
    return GestureDetector(
      onTap: () => onTap(idx),
      behavior: HitTestBehavior.opaque,
      child: SizedBox(width: 60, child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        Icon(icon, size: 22, color: sel ? kPrimary : kLight),
        const SizedBox(height: 4),
        Text(label, style: TextStyle(fontSize: 10, fontWeight: sel ? FontWeight.w600 : FontWeight.w400, color: sel ? kPrimary : kLight)),
      ])),
    );
  }
}

// ═══════════════════════════════════════════════════════════
// HOME BODY
// ═══════════════════════════════════════════════════════════
class HomeBody extends StatelessWidget {
  final VoidCallback onRefresh;
  const HomeBody({super.key, required this.onRefresh});

  String get _greeting {
    final h = DateTime.now().hour;
    if (h < 12) return 'Good Morning';
    if (h < 17) return 'Good Afternoon';
    return 'Good Evening';
  }

  @override
  Widget build(BuildContext context) {
    final taken   = appMeds.where((m) => m.status == 'taken').length;
    final total   = appMeds.length;
    final pending = appMeds.where((m) => m.status == 'pending').toList();
    final next    = pending.isNotEmpty ? pending.first : null;
    final name    = appUserName.isEmpty ? 'User' : appUserName;
    final initials = name.isNotEmpty ? name[0].toUpperCase() : 'U';

    return Scaffold(
      backgroundColor: kBg,
      body: SafeArea(child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const SizedBox(height: 16),
          // Header
          Row(children: [
            CircleAvatar(radius: 24, backgroundColor: kPinkMed,
              child: Text(initials, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: kPrimary))),
            const SizedBox(width: 12),
            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(_greeting, style: const TextStyle(fontSize: 13, color: kMedium)),
              Text('$name ☀️', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: kDark)),
              Text(_todayLabel(), style: const TextStyle(fontSize: 12, color: kMedium)),
            ]),
            const Spacer(),
            Container(padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(color: kWhite, borderRadius: BorderRadius.circular(12)),
              child: const Icon(Icons.notifications_none_rounded, color: kPrimary, size: 22)),
          ]),
          const SizedBox(height: 16),
          // Pending banner
          if (pending.isNotEmpty)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(color: kPinkSoft, borderRadius: BorderRadius.circular(12)),
              child: Row(children: [
                const Icon(Icons.info_outline_rounded, color: kPrimary, size: 18),
                const SizedBox(width: 10),
                RichText(text: TextSpan(style: const TextStyle(fontSize: 13, color: kDark), children: [
                  const TextSpan(text: 'You have '),
                  TextSpan(text: '${pending.length} pending', style: const TextStyle(fontWeight: FontWeight.w700, color: kPrimary)),
                  const TextSpan(text: ' doses today.'),
                ])),
              ]),
            ),
          const SizedBox(height: 20),
          const Text('Daily Progress', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: kDark)),
          const SizedBox(height: 12),
          _ProgressCard(taken: taken, total: total, nextLabel: next?.name ?? 'All done!', nextTime: next?.time ?? '—'),
          const SizedBox(height: 20),
          // Actions
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            const Text('Actions', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: kDark)),
            GestureDetector(
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ActivitiesScreen())),
              child: const Text('View All', style: TextStyle(color: kPrimary, fontWeight: FontWeight.w600, fontSize: 13))),
          ]),
          const SizedBox(height: 12),
          Row(children: [
            _actionTile(context, Icons.medical_services_rounded, 'Prescriptions'),
            const SizedBox(width: 10),
            _actionTile(context, Icons.local_pharmacy_rounded,   'Pharmacist'),
            const SizedBox(width: 10),
            _actionTile(context, Icons.book_rounded,             'Journal'),
          ]),
          const SizedBox(height: 20),
          const Text('Family Circle', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: kDark)),
          const SizedBox(height: 12),
          Row(children: ['Dad', 'Mom', 'David'].map((n) => Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Column(children: [
              CircleAvatar(radius: 28, backgroundColor: kPinkMed,
                child: Text(n[0], style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: kPrimary))),
              const SizedBox(height: 6),
              Text(n, style: const TextStyle(fontSize: 11, color: kMedium)),
            ]),
          )).toList()),
          const SizedBox(height: 24),
        ]),
      )),
    );
  }

  String _todayLabel() {
    final now = DateTime.now();
    const days = ['Mon','Tue','Wed','Thu','Fri','Sat','Sun'];
    const months = ['Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'];
    return '${days[now.weekday-1]}, ${months[now.month-1]} ${now.day}';
  }

  Widget _actionTile(BuildContext ctx, IconData icon, String label) => Expanded(
    child: GestureDetector(
      onTap: () => Navigator.push(ctx, MaterialPageRoute(builder: (_) => const ActivitiesScreen())),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(color: kWhite, borderRadius: BorderRadius.circular(16)),
        child: Column(children: [
          Container(padding: const EdgeInsets.all(10),
            decoration: const BoxDecoration(color: kPinkSoft, shape: BoxShape.circle),
            child: Icon(icon, color: kPrimary, size: 20)),
          const SizedBox(height: 8),
          Text(label, textAlign: TextAlign.center, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: kDark)),
        ]),
      ),
    ),
  );
}

// ═══════════════════════════════════════════════════════════
// PROGRESS CARD
// ═══════════════════════════════════════════════════════════
class _ProgressCard extends StatelessWidget {
  final int taken, total;
  final String nextLabel, nextTime;
  const _ProgressCard({required this.taken, required this.total, required this.nextLabel, required this.nextTime});

  @override
  Widget build(BuildContext context) {
    final double pct = total > 0 ? taken / total : 0;
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [kPrimary, kPrimaryLt], begin: Alignment.topLeft, end: Alignment.bottomRight),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: kPrimary.withOpacity(0.3), blurRadius: 16, offset: const Offset(0, 6))]),
      child: Row(children: [
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('Daily Progress', style: TextStyle(color: Colors.white70, fontSize: 13, fontWeight: FontWeight.w500)),
          const SizedBox(height: 4),
          Text('$taken of $total doses', style: const TextStyle(color: kWhite, fontSize: 22, fontWeight: FontWeight.w800)),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(color: kWhite.withOpacity(0.25), borderRadius: BorderRadius.circular(20)),
            child: Text('Next: $nextLabel ($nextTime)', style: const TextStyle(color: kWhite, fontSize: 11, fontWeight: FontWeight.w600))),
        ])),
        const SizedBox(width: 16),
        SizedBox(width: 72, height: 72, child: Stack(alignment: Alignment.center, children: [
          CircularProgressIndicator(value: pct, strokeWidth: 7,
            backgroundColor: kWhite.withOpacity(0.3),
            valueColor: const AlwaysStoppedAnimation<Color>(kWhite)),
          Text('${(pct * 100).round()}%', style: const TextStyle(color: kWhite, fontSize: 16, fontWeight: FontWeight.w800)),
        ])),
      ]),
    );
  }
}

// ═══════════════════════════════════════════════════════════
// ROUTINE PAGE
// ═══════════════════════════════════════════════════════════
class RoutinePage extends StatefulWidget {
  final VoidCallback onRefresh;
  const RoutinePage({super.key, required this.onRefresh});
  @override State<RoutinePage> createState() => _RoutineState();
}
class _RoutineState extends State<RoutinePage> {
  void _refresh() => setState(() {});

  @override
  Widget build(BuildContext context) {
    final taken = appMeds.where((m) => m.status == 'taken').length;
    return Scaffold(
      backgroundColor: kBg,
      appBar: AppBar(
        title: Column(children: [
          const Text('Routine'),
          Text('PINKOFHEALTH', style: TextStyle(fontSize: 10, color: kPrimary, fontWeight: FontWeight.w700, letterSpacing: 1)),
        ]),
      ),
      body: appMeds.isEmpty
          ? _emptyState()
          : SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                // Progress bar
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(color: kWhite, borderRadius: BorderRadius.circular(16)),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                      const Text('Daily Completion', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: kDark)),
                      Text('$taken of ${appMeds.length}', style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: kPrimary)),
                    ]),
                    const SizedBox(height: 8),
                    ClipRRect(borderRadius: BorderRadius.circular(10),
                      child: LinearProgressIndicator(
                        value: appMeds.isEmpty ? 0 : taken / appMeds.length,
                        minHeight: 10, backgroundColor: kPinkSoft,
                        valueColor: const AlwaysStoppedAnimation<Color>(kPrimary))),
                  ]),
                ),
                const SizedBox(height: 20),
                const Text('My Schedule', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: kDark)),
                const SizedBox(height: 12),
                ...appMeds.asMap().entries.map((e) => _medRow(context, e.value, e.key == appMeds.length - 1)),
              ]),
            ),
    );
  }

  Widget _emptyState() => Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
    Container(padding: const EdgeInsets.all(20), decoration: const BoxDecoration(color: kPinkSoft, shape: BoxShape.circle),
      child: const Icon(Icons.medication_rounded, color: kPrimary, size: 40)),
    const SizedBox(height: 16),
    const Text('No medications yet', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: kDark)),
    const SizedBox(height: 8),
    const Text('Tap + to add your first medication reminder.', textAlign: TextAlign.center, style: TextStyle(color: kMedium)),
  ]));

  Widget _medRow(BuildContext context, Med m, bool isLast) {
    final isTaken   = m.status == 'taken';
    final isSkipped = m.status == 'skipped';
    return Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Column(children: [
        Container(width: 36, height: 36,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isTaken ? kPrimary : kPinkSoft,
            border: Border.all(color: isTaken ? kPrimary : const Color(0xFFE5E7EB), width: 1.5)),
          child: Icon(
            isTaken ? Icons.check_rounded : isSkipped ? Icons.close_rounded : Icons.alarm_rounded,
            color: isTaken ? kWhite : isSkipped ? kMedium : kPrimary, size: 16)),
        if (!isLast) Container(width: 1.5, height: 60, color: const Color(0xFFE5E7EB)),
      ]),
      const SizedBox(width: 14),
      Expanded(child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(color: kWhite, borderRadius: BorderRadius.circular(14)),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          if (m.label.isNotEmpty)
            Padding(padding: const EdgeInsets.only(bottom: 6),
              child: Text(m.label, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: kPrimary, letterSpacing: 0.5))),
          if (m.note != null)
            Container(margin: const EdgeInsets.only(bottom: 8), padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(color: kPinkSoft, borderRadius: BorderRadius.circular(10)),
              child: Text('"${m.note}"', style: const TextStyle(fontSize: 12, color: kDark))),
          Row(children: [
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(m.name, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: kDark)),
              const SizedBox(height: 2),
              Text(m.dosage, style: const TextStyle(fontSize: 12, color: kMedium)),
            ])),
            Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
              Text(m.time, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: kDark)),
              const SizedBox(height: 4),
              _StatusChip(status: m.status),
            ]),
          ]),
          if (!isTaken && !isSkipped) ...[
            const SizedBox(height: 12),
            Row(children: [
              Expanded(child: GestureDetector(
                onTap: () {
                  setState(() => m.status = 'taken');
                  widget.onRefresh();
                  Navigator.push(context, MaterialPageRoute(builder: (_) => AlarmScreen(med: m)));
                },
                child: Container(height: 40,
                  decoration: BoxDecoration(color: kPrimary, borderRadius: BorderRadius.circular(20)),
                  child: const Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                    Icon(Icons.check, color: kWhite, size: 16),
                    SizedBox(width: 6),
                    Text('Mark Done', style: TextStyle(color: kWhite, fontWeight: FontWeight.w700, fontSize: 13)),
                  ])))),
              const SizedBox(width: 10),
              GestureDetector(
                onTap: () { setState(() => m.status = 'skipped'); widget.onRefresh(); },
                child: Container(width: 40, height: 40,
                  decoration: BoxDecoration(color: const Color(0xFFF3F4F6), borderRadius: BorderRadius.circular(20)),
                  child: const Icon(Icons.close, color: kMedium, size: 18))),
            ]),
          ],
        ]),
      )),
    ]);
  }
}

class _StatusChip extends StatelessWidget {
  final String status;
  const _StatusChip({required this.status});
  @override
  Widget build(BuildContext context) {
    Color bg; Color fg; String label;
    switch (status) {
      case 'taken':   bg = const Color(0xFFECFDF5); fg = kSuccess; label = 'Taken';   break;
      case 'skipped': bg = const Color(0xFFFFF3E0); fg = kWarning; label = 'Skipped'; break;
      default:        bg = kPinkSoft;               fg = kPrimary; label = 'Pending';
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(20)),
      child: Text(label, style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: fg)));
  }
}

// ═══════════════════════════════════════════════════════════
// ALARM SCREEN (Senior Mode)
// ═══════════════════════════════════════════════════════════
class AlarmScreen extends StatelessWidget {
  final Med med;
  const AlarmScreen({super.key, required this.med});

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: const Color(0xFFFAF9F7),
    body: SafeArea(child: Column(children: [
      Padding(padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Row(children: [
            Container(padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(color: kPinkSoft, borderRadius: BorderRadius.circular(8)),
              child: const Icon(Icons.medical_services_rounded, color: kPrimary, size: 18)),
            const SizedBox(width: 8),
            const Text('PinkofHealth', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: kDark)),
          ]),
          Container(padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: kPinkSoft, borderRadius: BorderRadius.circular(10)),
            child: const Icon(Icons.volume_up_rounded, color: kPrimary, size: 22)),
        ])),
      const Spacer(),
      Container(width: 200, height: 200,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: kPinkMed, width: 3),
          color: const Color(0xFF1A1A1A),
          boxShadow: [BoxShadow(color: kPrimary.withOpacity(0.15), blurRadius: 20, offset: const Offset(0, 8))]),
        child: const Center(child: Icon(Icons.medication_rounded, size: 80, color: Color(0xFFFFB347)))),
      const SizedBox(height: 36),
      const Text('Time for your', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800, color: kDark)),
      Text(med.name, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w800, color: kPrimary)),
      const SizedBox(height: 12),
      Text(med.dosage, style: const TextStyle(fontSize: 16, color: kMedium)),
      const Spacer(),
      Padding(padding: const EdgeInsets.symmetric(horizontal: 24), child: Column(children: [
        SizedBox(width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.check_circle_outline_rounded, size: 22),
            label: const Text("I'VE TAKEN IT!", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, letterSpacing: 0.5)),
            style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 18),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30))))),
        const SizedBox(height: 14),
        SizedBox(width: double.infinity,
          child: OutlinedButton.icon(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.phone_rounded, color: kDark, size: 20),
            label: const Text('Call Family', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: kDark)),
            style: OutlinedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 16),
              side: const BorderSide(color: Color(0xFFE5E7EB), width: 1.5),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30))))),
        const SizedBox(height: 32),
      ])),
    ])),
  );
}

// ═══════════════════════════════════════════════════════════
// ADD TASK SCREEN
// ═══════════════════════════════════════════════════════════
class AddTaskScreen extends StatefulWidget {
  final Function(Med) onAdd;
  const AddTaskScreen({super.key, required this.onAdd});
  @override State<AddTaskScreen> createState() => _AddTaskState();
}
class _AddTaskState extends State<AddTaskScreen> {
  String _repeat = 'Daily';
  bool _saving = false;
  TimeOfDay? _time;
  final _nameC  = TextEditingController();
  final _doseC  = TextEditingController();
  final _descC  = TextEditingController();
  final _noteC  = TextEditingController();

  @override void dispose() { _nameC.dispose(); _doseC.dispose(); _descC.dispose(); _noteC.dispose(); super.dispose(); }

  Future<void> _save() async {
    if (_nameC.text.isEmpty) { _snack('Enter medicine name.'); return; }
    if (_time == null)       { _snack('Select a time.');       return; }
    setState(() => _saving = true);
    await Future.delayed(const Duration(milliseconds: 600));
    final h = _time!.hour; final m = _time!.minute;
    final period = h >= 12 ? 'PM' : 'AM';
    final hour12 = h > 12 ? h - 12 : (h == 0 ? 12 : h);
    final timeStr = '$hour12:${m.toString().padLeft(2,'0')} $period';
    widget.onAdd(Med(
      DateTime.now().millisecondsSinceEpoch.toString(),
      _nameC.text.trim(),
      _doseC.text.isEmpty ? '1 dose' : _doseC.text.trim(),
      timeStr,
      note: _noteC.text.isEmpty ? null : _noteC.text.trim(),
      label: _repeat.toUpperCase(),
    ));
    setState(() => _saving = false);
    if (mounted) {
      _snack('✅ Task added!');
      Navigator.pop(context);
    }
  }

  void _snack(String msg) => ScaffoldMessenger.of(context)
      .showSnackBar(SnackBar(content: Text(msg), backgroundColor: kPrimary));

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: kBg,
    appBar: AppBar(
      leading: IconButton(icon: const Icon(Icons.arrow_back_ios_rounded, size: 18), onPressed: () => Navigator.pop(context)),
      title: Column(children: [
        const Text('Add Task'),
        Text('PINKOFHEALTH', style: TextStyle(fontSize: 10, color: kPrimary, fontWeight: FontWeight.w700, letterSpacing: 1)),
      ]),
    ),
    body: SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const SizedBox(height: 16),
        _lbl('Medicine Name'), const SizedBox(height: 8),
        TextField(controller: _nameC, decoration: const InputDecoration(hintText: 'e.g. Vitamin D3')),
        const SizedBox(height: 16),
        _lbl('Dosage'), const SizedBox(height: 8),
        TextField(controller: _doseC, decoration: const InputDecoration(hintText: 'e.g. 1000 IU capsule')),
        const SizedBox(height: 16),
        _lbl('Description (optional)'), const SizedBox(height: 8),
        TextField(controller: _descC, decoration: const InputDecoration(hintText: 'Max. 20 words')),
        const SizedBox(height: 16),
        _lbl('Note for family (optional)'), const SizedBox(height: 8),
        TextField(controller: _noteC, decoration: const InputDecoration(hintText: 'e.g. Take with food')),
        const SizedBox(height: 16),
        _lbl('Time'), const SizedBox(height: 8),
        GestureDetector(
          onTap: () async {
            final picked = await showTimePicker(context: context, initialTime: TimeOfDay.now(),
              builder: (ctx, child) => Theme(
                data: Theme.of(ctx).copyWith(colorScheme: const ColorScheme.light(primary: kPrimary)),
                child: child!));
            if (picked != null) setState(() => _time = picked);
          },
          child: Container(width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(color: kWhite, borderRadius: BorderRadius.circular(12)),
            child: Row(children: [
              Icon(Icons.access_time_rounded, color: _time != null ? kPrimary : kLight, size: 18),
              const SizedBox(width: 10),
              Text(_time != null ? _time!.format(context) : 'Select time',
                style: TextStyle(color: _time != null ? kDark : kLight, fontSize: 14)),
            ])),
        ),
        const SizedBox(height: 16),
        _lbl('Repeat'), const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(color: kWhite, borderRadius: BorderRadius.circular(30)),
          child: Row(children: ['Once','Daily','Weekly','Monthly'].map((opt) {
            final bool sel = _repeat == opt;
            return Expanded(child: GestureDetector(
              onTap: () => setState(() => _repeat = opt),
              child: AnimatedContainer(duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(vertical: 10),
                decoration: BoxDecoration(color: sel ? kPrimary : Colors.transparent, borderRadius: BorderRadius.circular(26)),
                child: Center(child: Text(opt, style: TextStyle(
                  fontSize: 13, fontWeight: sel ? FontWeight.w700 : FontWeight.w500,
                  color: sel ? kWhite : kMedium)))),
            ));
          }).toList()),
        ),
        const SizedBox(height: 36),
        SizedBox(width: double.infinity,
          child: ElevatedButton(
            onPressed: _saving ? null : _save,
            child: _saving
                ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(color: kWhite, strokeWidth: 2))
                : const Text('Add Task'))),
        const SizedBox(height: 24),
      ]),
    ),
  );

  Widget _lbl(String t) => Text(t, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: kDark));
}

// ═══════════════════════════════════════════════════════════
// ACTIVITIES SCREEN
// ═══════════════════════════════════════════════════════════
class ActivitiesScreen extends StatelessWidget {
  const ActivitiesScreen({super.key});

  static const _items = [
    {'icon': Icons.medical_services_rounded,   'label': 'Prescriptions', 'emergency': false},
    {'icon': Icons.local_pharmacy_rounded,     'label': 'Pharmacist',    'emergency': false},
    {'icon': Icons.edit_note_rounded,          'label': 'Journal',       'emergency': false},
    {'icon': Icons.self_improvement_rounded,   'label': 'Meditation',    'emergency': false},
    {'icon': Icons.medication_liquid_rounded,  'label': 'Order Refills', 'emergency': false},
    {'icon': Icons.monitor_heart_rounded,      'label': 'Vitals',        'emergency': false},
    {'icon': Icons.medical_information_rounded,'label': 'Physician',     'emergency': false},
    {'icon': Icons.emergency_rounded,          'label': 'Emergency',     'emergency': true},
  ];

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: kBg,
    appBar: AppBar(
      leading: IconButton(icon: const Icon(Icons.arrow_back_ios_rounded, size: 18), onPressed: () => Navigator.pop(context)),
      title: Column(children: [
        const Text('Activities'),
        Text('PINKOFHEALTH', style: TextStyle(fontSize: 10, color: kPrimary, fontWeight: FontWeight.w700, letterSpacing: 1)),
      ]),
    ),
    body: Padding(
      padding: const EdgeInsets.all(16),
      child: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, crossAxisSpacing: 12, mainAxisSpacing: 12, childAspectRatio: 1.1),
        itemCount: _items.length,
        itemBuilder: (ctx, i) {
          final item = _items[i];
          final isEm = item['emergency'] as bool;
          return GestureDetector(
            onTap: () {
              if (isEm) {
                showDialog(context: ctx, builder: (_) => AlertDialog(
                  title: const Text('Emergency'),
                  content: const Text('Call emergency services?'),
                  actions: [
                    TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
                    ElevatedButton(
                      onPressed: () => Navigator.pop(ctx),
                      style: ElevatedButton.styleFrom(backgroundColor: kPrimary),
                      child: const Text('Call Now')),
                  ]));
              }
            },
            child: Container(
              decoration: BoxDecoration(color: kWhite, borderRadius: BorderRadius.circular(20),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10, offset: const Offset(0, 2))]),
              child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                Container(width: 54, height: 54,
                  decoration: BoxDecoration(color: isEm ? kPrimary.withOpacity(0.1) : kPinkSoft, shape: BoxShape.circle),
                  child: Icon(item['icon'] as IconData, color: kPrimary, size: 26)),
                const SizedBox(height: 12),
                Text(item['label'] as String,
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: isEm ? kPrimary : kDark)),
              ]),
            ),
          );
        },
      ),
    ),
  );
}

// ═══════════════════════════════════════════════════════════
// FAMILY PAGE
// ═══════════════════════════════════════════════════════════
class FamilyPage extends StatefulWidget {
  final VoidCallback onRefresh;
  const FamilyPage({super.key, required this.onRefresh});
  @override State<FamilyPage> createState() => _FamilyState();
}
class _FamilyState extends State<FamilyPage> {
  final _msgC = TextEditingController();
  String _cat = 'GENERAL';
  final _cats = ['GENERAL', 'MEDICATION', 'PHYSICAL ACTIVITY', 'VITALS'];

  @override void dispose() { _msgC.dispose(); super.dispose(); }

  void _post() {
    if (_msgC.text.trim().isEmpty) return;
    final h  = DateTime.now().hour;
    final m  = DateTime.now().minute;
    final pd = h >= 12 ? 'PM' : 'AM';
    final h12 = h > 12 ? h - 12 : (h == 0 ? 12 : h);
    setState(() {
      appLogs.insert(0, CareLog(
        appUserName.isEmpty ? 'You' : appUserName,
        _msgC.text.trim(), _cat,
        '$h12:${m.toString().padLeft(2,'0')} $pd',
      ));
      _msgC.clear();
    });
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: kBg,
    appBar: AppBar(
      title: Column(children: [
        const Text('Family Circle'),
        Text('PINKOFHEALTH', style: TextStyle(fontSize: 10, color: kPrimary, fontWeight: FontWeight.w700, letterSpacing: 1)),
      ]),
    ),
    body: Column(children: [
      Expanded(child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const SizedBox(height: 8),
          const Text('Active Circle', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: kDark)),
          const SizedBox(height: 12),
          Row(children: [
            ...['You', 'Dad', 'Mr. Gupta'].map((n) => Padding(
              padding: const EdgeInsets.only(right: 14),
              child: Column(children: [
                Container(width: 56, height: 56,
                  decoration: BoxDecoration(shape: BoxShape.circle,
                    border: n == 'You' ? Border.all(color: kPrimary, width: 2.5) : null,
                    color: kPinkMed),
                  child: Center(child: Text(n[0], style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: kPrimary)))),
                const SizedBox(height: 6),
                Text(n, style: const TextStyle(fontSize: 11, color: kMedium)),
              ]),
            )),
            Column(children: [
              Container(width: 56, height: 56,
                decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: kPrimary, width: 2), color: kPinkSoft),
                child: const Icon(Icons.add, color: kPrimary, size: 24)),
              const SizedBox(height: 6),
              const Text('Invite', style: TextStyle(fontSize: 11, color: kPrimary)),
            ]),
          ]),
          const SizedBox(height: 24),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            const Text('Care Log', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: kDark)),
            Container(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
              decoration: BoxDecoration(color: kPinkSoft, borderRadius: BorderRadius.circular(20)),
              child: const Text('TODAY', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: kPrimary))),
          ]),
          const SizedBox(height: 12),
          if (appLogs.isEmpty)
            const Padding(padding: EdgeInsets.symmetric(vertical: 24),
              child: Center(child: Text('No care updates yet.', style: TextStyle(color: kMedium))))
          else
            ...appLogs.map((log) => _logEntry(log)),
          const SizedBox(height: 16),
        ]),
      )),
      // Input
      Container(
        padding: const EdgeInsets.fromLTRB(16, 10, 16, 20),
        decoration: BoxDecoration(color: kWhite,
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, -2))]),
        child: Column(children: [
          SingleChildScrollView(scrollDirection: Axis.horizontal,
            child: Row(children: _cats.map((c) {
              final sel = _cat == c;
              return GestureDetector(
                onTap: () => setState(() => _cat = c),
                child: Container(margin: const EdgeInsets.only(right: 8),
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                  decoration: BoxDecoration(color: sel ? kPrimary : kPinkSoft, borderRadius: BorderRadius.circular(20)),
                  child: Text(c, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: sel ? kWhite : kPrimary))));
            }).toList())),
          const SizedBox(height: 10),
          Row(children: [
            Expanded(child: TextField(controller: _msgC,
              decoration: InputDecoration(
                hintText: 'Share a care update...',
                hintStyle: const TextStyle(color: kLight, fontSize: 14),
                filled: true, fillColor: kBg,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(30), borderSide: BorderSide.none),
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12)))),
            const SizedBox(width: 10),
            GestureDetector(onTap: _post,
              child: Container(width: 44, height: 44,
                decoration: const BoxDecoration(color: kPrimary, shape: BoxShape.circle),
                child: const Icon(Icons.send_rounded, color: kWhite, size: 18))),
          ]),
        ]),
      ),
    ]),
  );

  Widget _logEntry(CareLog log) {
    IconData icon;
    switch (log.category) {
      case 'PHYSICAL ACTIVITY': icon = Icons.directions_walk_rounded; break;
      case 'MEDICATION':        icon = Icons.medication_rounded;       break;
      case 'VITALS':            icon = Icons.monitor_heart_rounded;    break;
      default:                  icon = Icons.info_rounded;
    }
    return Padding(padding: const EdgeInsets.only(bottom: 12),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        CircleAvatar(radius: 20, backgroundColor: kPinkMed,
          child: Text(log.sender[0].toUpperCase(), style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: kPrimary))),
        const SizedBox(width: 12),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Text(log.sender, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: kDark)),
            const Spacer(),
            Text(log.time, style: const TextStyle(fontSize: 11, color: kLight)),
          ]),
          const SizedBox(height: 6),
          Container(padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: kWhite, borderRadius: BorderRadius.circular(14)),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                Icon(icon, size: 14, color: kPrimary),
                const SizedBox(width: 6),
                Text(log.category, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: kPrimary, letterSpacing: 0.5)),
              ]),
              const SizedBox(height: 6),
              Text(log.message, style: const TextStyle(fontSize: 13, color: kDark, height: 1.4)),
            ])),
        ])),
      ]));
  }
}

// ═══════════════════════════════════════════════════════════
// SETTINGS PAGE
// ═══════════════════════════════════════════════════════════
class SettingsPage extends StatefulWidget {
  final VoidCallback onRefresh;
  const SettingsPage({super.key, required this.onRefresh});
  @override State<SettingsPage> createState() => _SettingsState();
}
class _SettingsState extends State<SettingsPage> {
  @override
  Widget build(BuildContext context) {
    final initials = appUserName.isNotEmpty ? appUserName[0].toUpperCase() : 'U';
    return Scaffold(
      backgroundColor: kBg,
      appBar: AppBar(
        title: Column(children: [
          const Text('Settings'),
          Text('PINKOFHEALTH', style: TextStyle(fontSize: 10, color: kPrimary, fontWeight: FontWeight.w700, letterSpacing: 1)),
        ]),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const SizedBox(height: 8),
          // Profile card
          Container(padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: kWhite, borderRadius: BorderRadius.circular(16)),
            child: Row(children: [
              CircleAvatar(radius: 28, backgroundColor: kPinkMed,
                child: Text(initials, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: kPrimary))),
              const SizedBox(width: 14),
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(appUserName.isEmpty ? 'User' : appUserName,
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: kDark)),
                Text(appUserEmail.isEmpty ? 'user@email.com' : appUserEmail,
                  style: const TextStyle(fontSize: 12, color: kMedium)),
                Container(margin: const EdgeInsets.only(top: 4),
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(color: kPinkSoft, borderRadius: BorderRadius.circular(10)),
                  child: const Text('FAMILY', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: kPrimary))),
              ]),
            ])),
          const SizedBox(height: 16),
          // Senior Mode
          Container(padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: seniorMode ? kPinkSoft : kWhite,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: seniorMode ? kPinkMed : Colors.transparent)),
            child: Row(children: [
              Container(padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(color: seniorMode ? kPrimary.withOpacity(0.1) : kBg, shape: BoxShape.circle),
                child: Icon(Icons.remove_red_eye_rounded, color: seniorMode ? kPrimary : kLight, size: 20)),
              const SizedBox(width: 12),
              const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Senior Mode', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: kDark)),
                SizedBox(height: 2),
                Text('Bigger buttons and simplified navigation.', style: TextStyle(fontSize: 12, color: kMedium)),
              ])),
              Switch(value: seniorMode, onChanged: (v) => setState(() => seniorMode = v), activeColor: kPrimary),
            ])),
          const SizedBox(height: 24),
          _sectionHeader('ACCOUNT & SAFETY'),
          const SizedBox(height: 10),
          _group([
            _Row(Icons.person_outline_rounded,  'My Profile',        'Edit personal info'),
            _Row(Icons.people_outline_rounded,   'Trusted Contacts',  'Manage family and emergency alerts'),
          ]),
          const SizedBox(height: 20),
          _sectionHeader('PREFERENCES'),
          const SizedBox(height: 10),
          _group([
            _Row(Icons.notifications_none_rounded, 'Notifications', 'Medication and care reminders'),
            _Row(Icons.text_fields_rounded,         'Accessibility', 'Large text and high contrast'),
          ]),
          const SizedBox(height: 20),
          _sectionHeader('SUPPORT'),
          const SizedBox(height: 10),
          _group([
            _Row(Icons.help_outline_rounded, 'Help Center',    ''),
            _Row(Icons.shield_outlined,      'Privacy Policy', ''),
          ]),
          const SizedBox(height: 24),
          GestureDetector(
            onTap: () => showDialog(context: context, builder: (_) => AlertDialog(
              title: const Text('Log Out'),
              content: const Text('Are you sure you want to log out?'),
              actions: [
                TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
                ElevatedButton(
                  onPressed: () {
                    appUserName = '';
                    appUserEmail = '';
                    Navigator.of(context).pushAndRemoveUntil(
                      MaterialPageRoute(builder: (_) => const LoginScreen()), (_) => false);
                  },
                  style: ElevatedButton.styleFrom(backgroundColor: kPrimary),
                  child: const Text('Log Out')),
              ])),
            child: Container(width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 16),
              decoration: BoxDecoration(color: kWhite, borderRadius: BorderRadius.circular(30),
                border: Border.all(color: kPinkMed)),
              child: const Center(child: Text('Log Out',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: kPrimary))))),
          const SizedBox(height: 32),
        ]),
      ),
    );
  }

  Widget _sectionHeader(String t) => Text(t,
    style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: kPrimary, letterSpacing: 1));

  Widget _group(List<_Row> rows) => Container(
    decoration: BoxDecoration(color: kWhite, borderRadius: BorderRadius.circular(16)),
    child: Column(children: rows.asMap().entries.map((e) {
      final isLast = e.key == rows.length - 1;
      return Column(children: [
        Padding(padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(children: [
            Container(width: 38, height: 38,
              decoration: BoxDecoration(color: kPinkSoft, borderRadius: BorderRadius.circular(10)),
              child: Icon(e.value.icon, color: kPrimary, size: 18)),
            const SizedBox(width: 14),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(e.value.title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: kDark)),
              if (e.value.sub.isNotEmpty)
                Text(e.value.sub, style: const TextStyle(fontSize: 12, color: kMedium), maxLines: 1, overflow: TextOverflow.ellipsis),
            ])),
            const Icon(Icons.arrow_forward_ios_rounded, size: 14, color: kLight),
          ])),
        if (!isLast) const Padding(padding: EdgeInsets.symmetric(horizontal: 16),
          child: Divider(height: 1, color: Color(0xFFF3F4F6))),
      ]);
    }).toList()),
  );
}

class _Row {
  final IconData icon;
  final String title, sub;
  const _Row(this.icon, this.title, this.sub);
}
