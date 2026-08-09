import 'package:flutter/material.dart';

// ══════════════════════════════════════════════════════════════
// COLORS
// ══════════════════════════════════════════════════════════════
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

// ══════════════════════════════════════════════════════════════
// MODELS
// ══════════════════════════════════════════════════════════════
class Med {
  final String id, name, dosage, time, label, repeat;
  String status;
  String? note;
  Med({required this.id, required this.name, required this.dosage,
    required this.time, this.label = '', this.repeat = 'Daily',
    this.status = 'pending', this.note});
}

class CareLog {
  final String sender, message, category, time;
  CareLog(this.sender, this.message, this.category, this.time);
}

class AppUser {
  String name, email, role;
  bool seniorMode;
  AppUser({required this.name, required this.email,
    this.role = 'family', this.seniorMode = false});
  String get initials {
    final p = name.trim().split(' ');
    if (p.length >= 2) return '${p[0][0]}${p[1][0]}'.toUpperCase();
    return name.isNotEmpty ? name[0].toUpperCase() : 'U';
  }
}

// ══════════════════════════════════════════════════════════════
// APP STATE  (local — no Firebase needed)
// ══════════════════════════════════════════════════════════════
class AppState extends ChangeNotifier {
  AppUser? user;
  bool get seniorMode => user?.seniorMode ?? false;

  // Fake user database for demo
  final Map<String, Map<String, String>> _fakeDb = {};

  // Medicine list
  final List<Med> meds = [
    Med(id:'1', name:'Heart Medication', dosage:'1 Tablet (Aspirin)',   time:'8:00 AM',  status:'taken',   label:'MORNING DOSE'),
    Med(id:'2', name:'Vitamin D3',       dosage:'1000 IU • With lunch', time:'1:00 PM',  status:'pending', label:'AFTERNOON DOSE', note:"Take this with your tea. I'll call you at noon!"),
    Med(id:'3', name:'BP Pill',          dosage:'Lisinopril 10mg',      time:'10:00 AM', status:'pending', label:'URGENT'),
  ];

  // Care logs
  final List<CareLog> logs = [
    CareLog('Asha',      'Dad took his walk today – 20 mins around the park. He felt energetic!', 'PHYSICAL ACTIVITY', '10:45 AM'),
    CareLog('Mr. Gupta', 'Refilled the heart meds. Ready for pickup at the main counter.',         'MEDICATION',        '09:30 AM'),
  ];

  // ── Auth (local simulation) ──────────────────
  String? _lastError;
  bool _loading = false;
  String? get lastError => _lastError;
  bool get isLoading => _loading;

  void _setLoading(bool v) { _loading = v; notifyListeners(); }
  void _setError(String? e) { _lastError = e; notifyListeners(); }
  void clearError() { _lastError = null; notifyListeners(); }

  Future<bool> signUp(String name, String email, String pass, String role) async {
    _setLoading(true); _setError(null);
    await Future.delayed(const Duration(milliseconds: 700));
    if (email.isEmpty || pass.isEmpty || name.isEmpty) {
      _setError('Please fill all fields.'); _setLoading(false); return false;
    }
    if (_fakeDb.containsKey(email)) {
      _setError('Email already registered. Sign in instead.'); _setLoading(false); return false;
    }
    _fakeDb[email] = {'name': name, 'pass': pass, 'role': role};
    user = AppUser(name: name, email: email, role: role);
    _setLoading(false); notifyListeners(); return true;
  }

  Future<bool> signIn(String email, String pass) async {
    _setLoading(true); _setError(null);
    await Future.delayed(const Duration(milliseconds: 700));
    if (email.isEmpty || pass.isEmpty) {
      _setError('Please fill all fields.'); _setLoading(false); return false;
    }
    // Accept any email/pass (demo) OR check fake DB
    final stored = _fakeDb[email];
    if (stored != null && stored['pass'] != pass) {
      _setError('Incorrect password.'); _setLoading(false); return false;
    }
    final name = stored?['name'] ?? email.split('@')[0];
    final role = stored?['role'] ?? 'family';
    user = AppUser(name: name, email: email, role: role);
    _setLoading(false); notifyListeners(); return true;
  }

  void signOut() { user = null; notifyListeners(); }

  // ── Medicines ────────────────────────────────
  void addMed(Med m) { meds.add(m); notifyListeners(); }
  void markTaken(String id) {
    final m = meds.firstWhere((x) => x.id == id, orElse: () => meds[0]);
    m.status = 'taken'; notifyListeners();
  }
  void markSkipped(String id) {
    final m = meds.firstWhere((x) => x.id == id, orElse: () => meds[0]);
    m.status = 'skipped'; notifyListeners();
  }
  void deleteMed(String id) { meds.removeWhere((x) => x.id == id); notifyListeners(); }

  // ── Care Logs ────────────────────────────────
  void addLog(String message, String category) {
    final now = DateTime.now();
    final h = now.hour; final m = now.minute;
    final pd = h >= 12 ? 'PM' : 'AM';
    final h12 = h > 12 ? h - 12 : (h == 0 ? 12 : h);
    logs.insert(0, CareLog(user?.name ?? 'You', message, category,
      '$h12:${m.toString().padLeft(2,'0')} $pd'));
    notifyListeners();
  }

  // ── Senior Mode ──────────────────────────────
  void toggleSenior(bool v) {
    user?.seniorMode = v; notifyListeners();
  }
}

// Simple inherited notifier
class StateScope extends InheritedNotifier<AppState> {
  const StateScope({super.key, required AppState state, required super.child})
      : super(notifier: state);
  static AppState of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<StateScope>()!.notifier!;
}

// ══════════════════════════════════════════════════════════════
// MAIN
// ══════════════════════════════════════════════════════════════
void main() => runApp(PinkApp(state: AppState()));

class PinkApp extends StatelessWidget {
  final AppState state;
  const PinkApp({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    return StateScope(
      state: state,
      child: ListenableBuilder(
        listenable: state,
        builder: (ctx, _) {
          final senior = state.seniorMode;
          return MaterialApp(
            title: 'PinkofHealth',
            debugShowCheckedModeBanner: false,
            theme: _theme(senior),
            home: const SplashScreen(),
          );
        },
      ),
    );
  }

  ThemeData _theme(bool senior) {
    final btnH  = senior ? 62.0 : 52.0;
    final btnSz = senior ? 20.0 : 16.0;
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(seedColor: kPrimary, primary: kPrimary),
      scaffoldBackgroundColor: kBg,
      appBarTheme: const AppBarTheme(backgroundColor: kBg, elevation: 0, centerTitle: true,
        iconTheme: IconThemeData(color: kDark),
        titleTextStyle: TextStyle(color: kDark, fontSize: 18, fontWeight: FontWeight.w700)),
      elevatedButtonTheme: ElevatedButtonThemeData(style: ElevatedButton.styleFrom(
        backgroundColor: kPrimary, foregroundColor: kWhite,
        minimumSize: Size(double.infinity, btnH),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        textStyle: TextStyle(fontSize: btnSz, fontWeight: FontWeight.w600))),
      inputDecorationTheme: InputDecorationTheme(
        filled: true, fillColor: kWhite,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: kPrimary, width: 1.5)),
        contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: senior ? 18 : 14),
        hintStyle: TextStyle(color: kLight, fontSize: senior ? 18 : 14)),
    );
  }
}

// ══════════════════════════════════════════════════════════════
// SPLASH
// ══════════════════════════════════════════════════════════════
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override State<SplashScreen> createState() => _SplashState();
}
class _SplashState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 1400))..forward();
  late final Animation<double> _fade  = Tween<double>(begin:0,end:1).animate(CurvedAnimation(parent:_c,curve:Curves.easeIn));
  late final Animation<double> _scale = Tween<double>(begin:0.7,end:1).animate(CurvedAnimation(parent:_c,curve:Curves.elasticOut));

  @override void initState() { super.initState(); Future.delayed(const Duration(seconds:3),_go); }
  void _go() { if(mounted) Navigator.pushReplacement(context,MaterialPageRoute(builder:(_)=>const LoginScreen())); }
  @override void dispose() { _c.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: Container(
      decoration: const BoxDecoration(gradient: LinearGradient(
        colors:[Color(0xFFFFF0F3),Color(0xFFFFD6E0)],begin:Alignment.topCenter,end:Alignment.bottomCenter)),
      child: SafeArea(child: Column(children:[
        Padding(padding:const EdgeInsets.all(24),child:Row(children:[
          Container(padding:const EdgeInsets.all(8),
            decoration:BoxDecoration(color:kPinkSoft,borderRadius:BorderRadius.circular(10)),
            child:const Icon(Icons.medical_services_rounded,color:kPrimary,size:20)),
          const SizedBox(width:8),
          const Text('PinkofHealth',style:TextStyle(fontSize:16,fontWeight:FontWeight.w700,color:kDark)),
        ])),
        Expanded(child:Column(mainAxisAlignment:MainAxisAlignment.center,children:[
          FadeTransition(opacity:_fade,child:ScaleTransition(scale:_scale,
            child:Container(width:170,height:170,
              decoration:BoxDecoration(shape:BoxShape.circle,color:kWhite.withOpacity(0.8)),
              child:const Center(child:Stack(alignment:Alignment.center,children:[
                Icon(Icons.favorite_rounded,size:100,color:Color(0x33FF3D6E)),
                Icon(Icons.favorite_rounded,size:68,color:Color(0x66FF3D6E)),
                Icon(Icons.favorite_rounded,size:40,color:kPrimary),
              ]))))),
          const SizedBox(height:36),
          FadeTransition(opacity:_fade,child:const Text('PinkofHealth',
            style:TextStyle(fontSize:32,fontWeight:FontWeight.w800,color:kPrimary))),
          const SizedBox(height:10),
          FadeTransition(opacity:_fade,child:const Padding(padding:EdgeInsets.symmetric(horizontal:48),
            child:Text('Compassionate medication and care routine management for your family.',
              textAlign:TextAlign.center,style:TextStyle(fontSize:13,color:kMedium,height:1.5)))),
        ])),
        Padding(padding:const EdgeInsets.fromLTRB(24,0,24,28),child:FadeTransition(opacity:_fade,
          child:Column(children:[
            SizedBox(width:double.infinity,child:ElevatedButton(onPressed:_go,child:const Text('Get Started'))),
            const SizedBox(height:14),
            GestureDetector(onTap:_go,child:const Text('I already have an account',
              style:TextStyle(color:kPrimary,fontWeight:FontWeight.w600,fontSize:14))),
          ]))),
      ])),
    ),
  );
}

// ══════════════════════════════════════════════════════════════
// LOGIN
// ══════════════════════════════════════════════════════════════
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override State<LoginScreen> createState() => _LoginState();
}
class _LoginState extends State<LoginScreen> {
  bool _isSignIn = true, _obscure = true;
  String _role = 'family';
  final _name  = TextEditingController();
  final _email = TextEditingController();
  final _pass  = TextEditingController();
  @override void dispose() { _name.dispose(); _email.dispose(); _pass.dispose(); super.dispose(); }

  Future<void> _submit() async {
    final st = StateScope.of(context);
    bool ok;
    if (_isSignIn) {
      ok = await st.signIn(_email.text.trim(), _pass.text);
    } else {
      if (_name.text.trim().isEmpty) { _snack('Enter your name.'); return; }
      ok = await st.signUp(_name.text.trim(), _email.text.trim(), _pass.text, _role);
    }
    if (ok && mounted) {
      Navigator.pushReplacement(context, MaterialPageRoute(builder:(_)=>const HomeScreen()));
    }
  }

  void _snack(String msg) => ScaffoldMessenger.of(context)
      .showSnackBar(SnackBar(content:Text(msg),backgroundColor:kPrimary));

  @override
  Widget build(BuildContext context) {
    final st = StateScope.of(context);
    return Scaffold(
      backgroundColor: const Color(0xFFFFF5F7),
      body: SafeArea(child: SingleChildScrollView(padding:const EdgeInsets.symmetric(horizontal:24),
        child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
          const SizedBox(height:48),
          RichText(text:const TextSpan(children:[
            TextSpan(text:'Welcome to\n',style:TextStyle(fontSize:28,fontWeight:FontWeight.w800,color:kDark,height:1.3)),
            TextSpan(text:'Pink',style:TextStyle(fontSize:28,fontWeight:FontWeight.w800,color:kPrimary)),
            TextSpan(text:'ofHealth',style:TextStyle(fontSize:28,fontWeight:FontWeight.w800,color:kDark)),
          ])),
          const SizedBox(height:8),
          const Text('Caring for your family starts here.',style:TextStyle(fontSize:14,color:kMedium)),
          const SizedBox(height:28),
          // Sign In / Join tab
          Container(decoration:BoxDecoration(color:kWhite,borderRadius:BorderRadius.circular(30)),
            padding:const EdgeInsets.all(4),
            child:Row(children:[_tab('Sign In',true),_tab('Join',false)])),
          const SizedBox(height:20),
          // Error banner
          if (st.lastError != null)
            Container(margin:const EdgeInsets.only(bottom:12),padding:const EdgeInsets.all(12),
              decoration:BoxDecoration(color:Colors.red.shade50,borderRadius:BorderRadius.circular(10),
                border:Border.all(color:Colors.red.shade200)),
              child:Row(children:[
                const Icon(Icons.error_outline,color:Colors.red,size:16),
                const SizedBox(width:8),
                Expanded(child:Text(st.lastError!,style:const TextStyle(color:Colors.red,fontSize:13))),
                GestureDetector(onTap:st.clearError,child:const Icon(Icons.close,color:Colors.red,size:16)),
              ])),
          if (!_isSignIn)...[
            _lbl('Full Name'),const SizedBox(height:8),
            TextField(controller:_name,textCapitalization:TextCapitalization.words,
              decoration:const InputDecoration(hintText:'Enter your name')),
            const SizedBox(height:14),
            _lbl('I am a'),const SizedBox(height:8),
            Container(padding:const EdgeInsets.all(4),
              decoration:BoxDecoration(color:kWhite,borderRadius:BorderRadius.circular(30)),
              child:Row(children:[_roleTab('Family Member','family'),_roleTab('Patient','patient')])),
            const SizedBox(height:14),
          ],
          _lbl('Email Address'),const SizedBox(height:8),
          TextField(controller:_email,keyboardType:TextInputType.emailAddress,
            decoration:const InputDecoration(hintText:'Enter your email')),
          const SizedBox(height:14),
          _lbl('Password'),const SizedBox(height:8),
          TextField(controller:_pass,obscureText:_obscure,decoration:InputDecoration(
            hintText:'Enter your password',
            suffixIcon:IconButton(
              icon:Icon(_obscure?Icons.visibility_off:Icons.visibility,color:kLight),
              onPressed:()=>setState(()=>_obscure=!_obscure)))),
          const SizedBox(height:28),
          SizedBox(width:double.infinity,
            child:ElevatedButton(
              onPressed:st.isLoading?null:_submit,
              child:st.isLoading
                  ?const SizedBox(width:22,height:22,child:CircularProgressIndicator(color:kWhite,strokeWidth:2))
                  :Text(_isSignIn?'Sign In':'Create Account'))),
          const SizedBox(height:24),
          const Center(child:Text('By continuing, you agree to our Terms of Service.',
            textAlign:TextAlign.center,style:TextStyle(color:kLight,fontSize:12))),
          const SizedBox(height:24),
        ]))),
    );
  }

  Widget _lbl(String t) => Text(t,style:const TextStyle(fontSize:14,fontWeight:FontWeight.w600,color:kDark));

  Widget _tab(String label,bool forSignIn) {
    final bool a = _isSignIn==forSignIn;
    return Expanded(child:GestureDetector(
      onTap:()=>setState(()=>_isSignIn=forSignIn),
      child:AnimatedContainer(duration:const Duration(milliseconds:200),
        padding:const EdgeInsets.symmetric(vertical:10),
        decoration:BoxDecoration(color:a?kWhite:Colors.transparent,borderRadius:BorderRadius.circular(26)),
        child:Center(child:Text(label,style:TextStyle(fontSize:14,
          fontWeight:a?FontWeight.w700:FontWeight.w500,color:a?kPrimary:kMedium))))));
  }

  Widget _roleTab(String label,String value) {
    final bool a = _role==value;
    return Expanded(child:GestureDetector(
      onTap:()=>setState(()=>_role=value),
      child:AnimatedContainer(duration:const Duration(milliseconds:200),
        padding:const EdgeInsets.symmetric(vertical:10),
        decoration:BoxDecoration(color:a?kPrimary:Colors.transparent,borderRadius:BorderRadius.circular(26)),
        child:Center(child:Text(label,style:TextStyle(fontSize:13,
          fontWeight:a?FontWeight.w700:FontWeight.w500,color:a?kWhite:kMedium))))));
  }
}

// ══════════════════════════════════════════════════════════════
// HOME SHELL
// ══════════════════════════════════════════════════════════════
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override State<HomeScreen> createState() => _HomeState();
}
class _HomeState extends State<HomeScreen> {
  int _idx = 0;
  void _nav(int i) {
    if (i==2) {
      Navigator.push(context,MaterialPageRoute(builder:(_)=>const AddTaskScreen()))
          .then((_)=>setState((){}));
      return;
    }
    setState(()=>_idx = i>2?i-1:i);
  }
  @override
  Widget build(BuildContext context) {
    final senior = StateScope.of(context).seniorMode;
    return Scaffold(
      body:IndexedStack(index:_idx,children:const[HomeBody(),RoutinePage(),FamilyPage(),SettingsPage()]),
      bottomNavigationBar:_BottomNav(currentIndex:_idx,onTap:_nav,senior:senior),
    );
  }
}

// ── Bottom Nav ──────────────────────────────────────────────
class _BottomNav extends StatelessWidget {
  final int currentIndex; final Function(int) onTap; final bool senior;
  const _BottomNav({required this.currentIndex,required this.onTap,required this.senior});
  @override
  Widget build(BuildContext context) => Container(
    decoration:BoxDecoration(color:kWhite,
      boxShadow:[BoxShadow(color:Colors.black.withOpacity(0.06),blurRadius:20,offset:const Offset(0,-4))]),
    child:SafeArea(child:SizedBox(height:senior?84:70,child:Stack(alignment:Alignment.center,children:[
      Row(mainAxisAlignment:MainAxisAlignment.spaceAround,children:[
        _item(Icons.home_rounded,'Home',0),
        _item(Icons.bar_chart_rounded,'Routine',1),
        SizedBox(width:senior?72:60),
        _item(Icons.people_alt_rounded,'Family',3),
        _item(Icons.settings_rounded,'Settings',4),
      ]),
      GestureDetector(onTap:()=>onTap(2),
        child:Container(width:senior?68:56,height:senior?68:56,
          decoration:BoxDecoration(color:kPrimary,shape:BoxShape.circle,
            boxShadow:[BoxShadow(color:kPrimary.withOpacity(0.4),blurRadius:12,offset:const Offset(0,4))]),
          child:Icon(Icons.add,color:kWhite,size:senior?34:28))),
    ]))),
  );
  Widget _item(IconData icon,String label,int idx) {
    final bool sel = (idx>2?idx-1:idx)==currentIndex;
    return GestureDetector(onTap:()=>onTap(idx),behavior:HitTestBehavior.opaque,
      child:SizedBox(width:senior?74:60,child:Column(mainAxisAlignment:MainAxisAlignment.center,children:[
        Icon(icon,size:senior?28:22,color:sel?kPrimary:kLight),
        const SizedBox(height:4),
        Text(label,style:TextStyle(fontSize:senior?12:10,
          fontWeight:sel?FontWeight.w600:FontWeight.w400,color:sel?kPrimary:kLight)),
      ])));
  }
}

// ══════════════════════════════════════════════════════════════
// HOME BODY
// ══════════════════════════════════════════════════════════════
class HomeBody extends StatelessWidget {
  const HomeBody({super.key});
  String get _greeting { final h=DateTime.now().hour; return h<12?'Good Morning':h<17?'Good Afternoon':'Good Evening'; }
  String get _today { final n=DateTime.now(); const d=['Mon','Tue','Wed','Thu','Fri','Sat','Sun']; const m=['Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec']; return '${d[n.weekday-1]}, ${m[n.month-1]} ${n.day}'; }

  @override
  Widget build(BuildContext context) {
    final st     = StateScope.of(context);
    final user   = st.user;
    final senior = st.seniorMode;
    final taken  = st.meds.where((m)=>m.status=='taken').length;
    final pending= st.meds.where((m)=>m.status=='pending').toList();
    final next   = pending.isNotEmpty?pending.first:null;
    final fs     = senior?1.25:1.0; // font scale factor

    return Scaffold(backgroundColor:kBg,
      body:SafeArea(child:SingleChildScrollView(padding:const EdgeInsets.symmetric(horizontal:20),
        child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
          const SizedBox(height:16),
          Row(children:[
            CircleAvatar(radius:senior?30:24,backgroundColor:kPinkMed,
              child:Text(user?.initials??'U',style:TextStyle(fontSize:senior?22:18,fontWeight:FontWeight.w700,color:kPrimary))),
            const SizedBox(width:12),
            Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
              Text(_greeting,style:TextStyle(fontSize:13*fs,color:kMedium)),
              Text('${user?.name??'User'} ☀️',style:TextStyle(fontSize:20*fs,fontWeight:FontWeight.w800,color:kDark)),
              Text(_today,style:TextStyle(fontSize:12*fs,color:kMedium)),
            ]),
            const Spacer(),
            Container(padding:const EdgeInsets.all(10),
              decoration:BoxDecoration(color:kWhite,borderRadius:BorderRadius.circular(12)),
              child:const Icon(Icons.notifications_none_rounded,color:kPrimary,size:22)),
          ]),
          const SizedBox(height:16),
          if (pending.isNotEmpty)
            Container(padding:const EdgeInsets.symmetric(horizontal:14,vertical:10),
              decoration:BoxDecoration(color:kPinkSoft,borderRadius:BorderRadius.circular(12)),
              child:Row(children:[
                const Icon(Icons.info_outline_rounded,color:kPrimary,size:18),const SizedBox(width:10),
                RichText(text:TextSpan(style:TextStyle(fontSize:13*fs,color:kDark),children:[
                  const TextSpan(text:'You have '),
                  TextSpan(text:'${pending.length} pending',style:const TextStyle(fontWeight:FontWeight.w700,color:kPrimary)),
                  const TextSpan(text:' doses today.'),
                ])),
              ])),
          const SizedBox(height:20),
          Text('Daily Progress',style:TextStyle(fontSize:18*fs,fontWeight:FontWeight.w800,color:kDark)),
          const SizedBox(height:12),
          _ProgressCard(taken:taken,total:st.meds.length,nextLabel:next?.name??'All done!',nextTime:next?.time??'—',senior:senior),
          const SizedBox(height:20),
          Row(mainAxisAlignment:MainAxisAlignment.spaceBetween,children:[
            Text('Actions',style:TextStyle(fontSize:18*fs,fontWeight:FontWeight.w800,color:kDark)),
            GestureDetector(
              onTap:()=>Navigator.push(context,MaterialPageRoute(builder:(_)=>const ActivitiesScreen())),
              child:const Text('View All',style:TextStyle(color:kPrimary,fontWeight:FontWeight.w600,fontSize:13))),
          ]),
          const SizedBox(height:12),
          Row(children:[
            _tile(context,Icons.medical_services_rounded,'Prescriptions',senior),const SizedBox(width:10),
            _tile(context,Icons.local_pharmacy_rounded,'Pharmacist',senior),const SizedBox(width:10),
            _tile(context,Icons.book_rounded,'Journal',senior),
          ]),
          const SizedBox(height:24),
        ]))));
  }
  Widget _tile(BuildContext ctx,IconData icon,String label,bool senior) => Expanded(
    child:GestureDetector(onTap:()=>Navigator.push(ctx,MaterialPageRoute(builder:(_)=>const ActivitiesScreen())),
      child:Container(padding:EdgeInsets.symmetric(vertical:senior?20:16),
        decoration:BoxDecoration(color:kWhite,borderRadius:BorderRadius.circular(16)),
        child:Column(children:[
          Container(padding:const EdgeInsets.all(10),decoration:const BoxDecoration(color:kPinkSoft,shape:BoxShape.circle),
            child:Icon(icon,color:kPrimary,size:senior?28:20)),
          const SizedBox(height:8),
          Text(label,textAlign:TextAlign.center,style:TextStyle(fontSize:senior?13:11,fontWeight:FontWeight.w600,color:kDark)),
        ]))));
}

// ── Progress Card ────────────────────────────────────────────
class _ProgressCard extends StatelessWidget {
  final int taken,total; final String nextLabel,nextTime; final bool senior;
  const _ProgressCard({required this.taken,required this.total,required this.nextLabel,required this.nextTime,required this.senior});
  @override
  Widget build(BuildContext context) {
    final double pct = total>0?taken/total:0;
    return Container(padding:const EdgeInsets.all(20),
      decoration:BoxDecoration(gradient:const LinearGradient(colors:[kPrimary,kPrimaryLt],begin:Alignment.topLeft,end:Alignment.bottomRight),
        borderRadius:BorderRadius.circular(20),
        boxShadow:[BoxShadow(color:kPrimary.withOpacity(0.3),blurRadius:16,offset:const Offset(0,6))]),
      child:Row(children:[
        Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
          Text('Daily Progress',style:TextStyle(color:Colors.white70,fontSize:senior?16:13,fontWeight:FontWeight.w500)),
          const SizedBox(height:4),
          Text('$taken of $total doses',style:TextStyle(color:kWhite,fontSize:senior?26:22,fontWeight:FontWeight.w800)),
          const SizedBox(height:8),
          Container(padding:const EdgeInsets.symmetric(horizontal:10,vertical:4),
            decoration:BoxDecoration(color:kWhite.withOpacity(0.25),borderRadius:BorderRadius.circular(20)),
            child:Text('Next: $nextLabel ($nextTime)',
              style:TextStyle(color:kWhite,fontSize:senior?14:11,fontWeight:FontWeight.w600))),
        ])),
        const SizedBox(width:16),
        SizedBox(width:senior?90:72,height:senior?90:72,
          child:Stack(alignment:Alignment.center,children:[
            CircularProgressIndicator(value:pct,strokeWidth:7,
              backgroundColor:kWhite.withOpacity(0.3),valueColor:const AlwaysStoppedAnimation<Color>(kWhite)),
            Text('${(pct*100).round()}%',style:TextStyle(color:kWhite,fontSize:senior?20:16,fontWeight:FontWeight.w800)),
          ])),
      ]));
  }
}

// ══════════════════════════════════════════════════════════════
// ROUTINE PAGE
// ══════════════════════════════════════════════════════════════
class RoutinePage extends StatelessWidget {
  const RoutinePage({super.key});
  @override
  Widget build(BuildContext context) {
    final st     = StateScope.of(context);
    final senior = st.seniorMode;
    final meds   = st.meds;
    final taken  = meds.where((m)=>m.status=='taken').length;

    return Scaffold(backgroundColor:kBg,
      appBar:AppBar(title:Column(children:[
        const Text('Routine'),
        Text('PINKOFHEALTH',style:TextStyle(fontSize:10,color:kPrimary,fontWeight:FontWeight.w700,letterSpacing:1)),
      ])),
      body: meds.isEmpty ? _empty(senior) : SingleChildScrollView(padding:const EdgeInsets.all(20),
        child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
          Container(padding:const EdgeInsets.all(16),decoration:BoxDecoration(color:kWhite,borderRadius:BorderRadius.circular(16)),
            child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
              Row(mainAxisAlignment:MainAxisAlignment.spaceBetween,children:[
                Text('Daily Completion',style:TextStyle(fontSize:senior?18:15,fontWeight:FontWeight.w700,color:kDark)),
                Text('$taken of ${meds.length}',style:TextStyle(fontSize:senior?18:14,fontWeight:FontWeight.w700,color:kPrimary)),
              ]),
              const SizedBox(height:8),
              ClipRRect(borderRadius:BorderRadius.circular(10),
                child:LinearProgressIndicator(value:meds.isEmpty?0:taken/meds.length,minHeight:senior?14:10,
                  backgroundColor:kPinkSoft,valueColor:const AlwaysStoppedAnimation<Color>(kPrimary))),
            ])),
          const SizedBox(height:20),
          Text('My Schedule',style:TextStyle(fontSize:senior?22:18,fontWeight:FontWeight.w800,color:kDark)),
          const SizedBox(height:12),
          ...meds.asMap().entries.map((e)=>_medRow(context,e.value,e.key==meds.length-1,senior,st)),
        ])),
    );
  }

  Widget _empty(bool senior) => Center(child:Column(mainAxisAlignment:MainAxisAlignment.center,children:[
    Container(padding:const EdgeInsets.all(20),decoration:const BoxDecoration(color:kPinkSoft,shape:BoxShape.circle),
      child:Icon(Icons.medication_rounded,color:kPrimary,size:senior?56:40)),
    const SizedBox(height:16),
    Text('No medications yet',style:TextStyle(fontSize:senior?22:18,fontWeight:FontWeight.w700,color:kDark)),
    const SizedBox(height:8),
    Text('Tap + to add your first reminder.',style:TextStyle(color:kMedium,fontSize:senior?16:14)),
  ]));

  Widget _medRow(BuildContext context,Med m,bool isLast,bool senior,AppState st) {
    final isTaken  = m.status=='taken';
    final isSkipped= m.status=='skipped';
    return Row(crossAxisAlignment:CrossAxisAlignment.start,children:[
      Column(children:[
        Container(width:senior?44:36,height:senior?44:36,
          decoration:BoxDecoration(shape:BoxShape.circle,color:isTaken?kPrimary:kPinkSoft,
            border:Border.all(color:isTaken?kPrimary:const Color(0xFFE5E7EB),width:1.5)),
          child:Icon(isTaken?Icons.check_rounded:isSkipped?Icons.close_rounded:Icons.alarm_rounded,
            color:isTaken?kWhite:isSkipped?kMedium:kPrimary,size:senior?22:16)),
        if(!isLast)Container(width:1.5,height:60,color:const Color(0xFFE5E7EB)),
      ]),
      const SizedBox(width:14),
      Expanded(child:Container(margin:const EdgeInsets.only(bottom:16),padding:const EdgeInsets.all(14),
        decoration:BoxDecoration(color:kWhite,borderRadius:BorderRadius.circular(14)),
        child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
          if(m.label.isNotEmpty)Padding(padding:const EdgeInsets.only(bottom:6),
            child:Text(m.label,style:TextStyle(fontSize:senior?13:10,fontWeight:FontWeight.w700,color:kPrimary,letterSpacing:0.5))),
          if(m.note!=null)Container(margin:const EdgeInsets.only(bottom:8),padding:const EdgeInsets.all(10),
            decoration:BoxDecoration(color:kPinkSoft,borderRadius:BorderRadius.circular(10)),
            child:Text('"${m.note}"',style:TextStyle(fontSize:senior?15:12,color:kDark))),
          Row(children:[
            Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
              Text(m.name,style:TextStyle(fontSize:senior?20:15,fontWeight:FontWeight.w700,color:kDark)),
              const SizedBox(height:2),
              Text(m.dosage,style:TextStyle(fontSize:senior?16:12,color:kMedium)),
            ])),
            Column(crossAxisAlignment:CrossAxisAlignment.end,children:[
              Text(m.time,style:TextStyle(fontSize:senior?16:13,fontWeight:FontWeight.w700,color:kDark)),
              const SizedBox(height:4),
              _Chip(status:m.status,senior:senior),
            ]),
          ]),
          if(!isTaken&&!isSkipped)...[
            const SizedBox(height:12),
            Row(children:[
              Expanded(child:GestureDetector(
                onTap:(){st.markTaken(m.id);Navigator.push(context,MaterialPageRoute(builder:(_)=>AlarmScreen(med:m)));},
                child:Container(height:senior?52:40,
                  decoration:BoxDecoration(color:kPrimary,borderRadius:BorderRadius.circular(senior?26:20)),
                  child:Row(mainAxisAlignment:MainAxisAlignment.center,children:[
                    Icon(Icons.check,color:kWhite,size:senior?22:16),const SizedBox(width:6),
                    Text('Mark Done',style:TextStyle(color:kWhite,fontWeight:FontWeight.w700,fontSize:senior?18:13)),
                  ])))),
              const SizedBox(width:10),
              GestureDetector(onTap:()=>st.markSkipped(m.id),
                child:Container(width:senior?52:40,height:senior?52:40,
                  decoration:BoxDecoration(color:const Color(0xFFF3F4F6),borderRadius:BorderRadius.circular(senior?26:20)),
                  child:Icon(Icons.close,color:kMedium,size:senior?24:18))),
            ]),
          ],
          if(isTaken||isSkipped)...[
            const SizedBox(height:8),
            GestureDetector(onTap:()=>st.deleteMed(m.id),
              child:Row(children:[const Icon(Icons.delete_outline,color:kLight,size:14),const SizedBox(width:4),
                Text('Remove',style:TextStyle(fontSize:senior?14:11,color:kLight))])),
          ],
        ]))),
    ]);
  }
}

class _Chip extends StatelessWidget {
  final String status; final bool senior;
  const _Chip({required this.status,this.senior=false});
  @override Widget build(BuildContext context) {
    Color bg,fg; String label;
    switch(status){
      case 'taken':  bg=const Color(0xFFECFDF5);fg=kSuccess;label='Taken';break;
      case 'skipped':bg=const Color(0xFFFFF3E0);fg=kWarning;label='Skipped';break;
      default:       bg=kPinkSoft;fg=kPrimary;label='Pending';
    }
    return Container(padding:const EdgeInsets.symmetric(horizontal:8,vertical:3),
      decoration:BoxDecoration(color:bg,borderRadius:BorderRadius.circular(20)),
      child:Text(label,style:TextStyle(fontSize:senior?13:10,fontWeight:FontWeight.w700,color:fg)));
  }
}

// ══════════════════════════════════════════════════════════════
// ALARM SCREEN  (Senior Mode fullscreen)
// ══════════════════════════════════════════════════════════════
class AlarmScreen extends StatelessWidget {
  final Med med;
  const AlarmScreen({super.key,required this.med});
  @override
  Widget build(BuildContext context) {
    final senior = StateScope.of(context).seniorMode;
    return Scaffold(backgroundColor:const Color(0xFFFAF9F7),
      body:SafeArea(child:Column(children:[
        Padding(padding:const EdgeInsets.symmetric(horizontal:20,vertical:16),
          child:Row(mainAxisAlignment:MainAxisAlignment.spaceBetween,children:[
            Row(children:[
              Container(padding:const EdgeInsets.all(6),decoration:BoxDecoration(color:kPinkSoft,borderRadius:BorderRadius.circular(8)),
                child:const Icon(Icons.medical_services_rounded,color:kPrimary,size:18)),
              const SizedBox(width:8),
              const Text('PinkofHealth',style:TextStyle(fontSize:15,fontWeight:FontWeight.w700,color:kDark)),
            ]),
            Container(padding:const EdgeInsets.all(8),decoration:BoxDecoration(color:kPinkSoft,borderRadius:BorderRadius.circular(10)),
              child:const Icon(Icons.volume_up_rounded,color:kPrimary,size:22)),
          ])),
        const Spacer(),
        Container(width:senior?240:200,height:senior?240:200,
          decoration:BoxDecoration(borderRadius:BorderRadius.circular(24),border:Border.all(color:kPinkMed,width:3),
            color:const Color(0xFF1A1A1A),
            boxShadow:[BoxShadow(color:kPrimary.withOpacity(0.15),blurRadius:20,offset:const Offset(0,8))]),
          child:Center(child:Icon(Icons.medication_rounded,size:senior?110:80,color:const Color(0xFFFFB347)))),
        const SizedBox(height:36),
        Text('Time for your',style:TextStyle(fontSize:senior?34:28,fontWeight:FontWeight.w800,color:kDark)),
        Text(med.name,style:TextStyle(fontSize:senior?34:28,fontWeight:FontWeight.w800,color:kPrimary)),
        const SizedBox(height:12),
        Text(med.dosage,style:TextStyle(fontSize:senior?20:16,color:kMedium)),
        const Spacer(),
        Padding(padding:const EdgeInsets.symmetric(horizontal:24),child:Column(children:[
          SizedBox(width:double.infinity,
            child:ElevatedButton.icon(
              onPressed:()=>Navigator.pop(context),
              icon:Icon(Icons.check_circle_outline_rounded,size:senior?28:22),
              label:Text("I'VE TAKEN IT!",style:TextStyle(fontSize:senior?22:18,fontWeight:FontWeight.w800,letterSpacing:0.5)),
              style:ElevatedButton.styleFrom(padding:EdgeInsets.symmetric(vertical:senior?22:18),
                shape:RoundedRectangleBorder(borderRadius:BorderRadius.circular(30))))),
          const SizedBox(height:14),
          SizedBox(width:double.infinity,
            child:OutlinedButton.icon(
              onPressed:()=>Navigator.pop(context),
              icon:Icon(Icons.phone_rounded,color:kDark,size:senior?26:20),
              label:Text('Call Family',style:TextStyle(fontSize:senior?20:18,fontWeight:FontWeight.w700,color:kDark)),
              style:OutlinedButton.styleFrom(padding:EdgeInsets.symmetric(vertical:senior?20:16),
                side:const BorderSide(color:Color(0xFFE5E7EB),width:1.5),
                shape:RoundedRectangleBorder(borderRadius:BorderRadius.circular(30))))),
          const SizedBox(height:32),
        ])),
      ])));
  }
}

// ══════════════════════════════════════════════════════════════
// ADD TASK
// ══════════════════════════════════════════════════════════════
class AddTaskScreen extends StatefulWidget {
  const AddTaskScreen({super.key});
  @override State<AddTaskScreen> createState() => _AddTaskState();
}
class _AddTaskState extends State<AddTaskScreen> {
  String _repeat = 'Daily'; bool _saving = false;
  TimeOfDay? _time;
  final _nameC=TextEditingController(),_doseC=TextEditingController(),_noteC=TextEditingController();
  @override void dispose(){_nameC.dispose();_doseC.dispose();_noteC.dispose();super.dispose();}

  Future<void> _save() async {
    if(_nameC.text.isEmpty){_snack('Enter medicine name.');return;}
    if(_time==null){_snack('Select a time.');return;}
    setState(()=>_saving=true);
    await Future.delayed(const Duration(milliseconds:400));
    final h=_time!.hour;final m=_time!.minute;
    final pd=h>=12?'PM':'AM';final h12=h>12?h-12:(h==0?12:h);
    final timeStr='$h12:${m.toString().padLeft(2,'0')} $pd';
    StateScope.of(context).addMed(Med(
      id:DateTime.now().millisecondsSinceEpoch.toString(),
      name:_nameC.text.trim(),
      dosage:_doseC.text.isEmpty?'1 dose':_doseC.text.trim(),
      time:timeStr,label:_repeat.toUpperCase(),repeat:_repeat,
      note:_noteC.text.isEmpty?null:_noteC.text.trim(),
    ));
    setState(()=>_saving=false);
    _snack('✅ Task added!');
    if(mounted)Navigator.pop(context);
  }

  void _snack(String msg)=>ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:Text(msg),backgroundColor:kPrimary));

  @override
  Widget build(BuildContext context) {
    final senior = StateScope.of(context).seniorMode;
    return Scaffold(backgroundColor:kBg,
      appBar:AppBar(
        leading:IconButton(icon:const Icon(Icons.arrow_back_ios_rounded,size:18),onPressed:()=>Navigator.pop(context)),
        title:Column(children:[const Text('Add Task'),
          Text('PINKOFHEALTH',style:TextStyle(fontSize:10,color:kPrimary,fontWeight:FontWeight.w700,letterSpacing:1))])),
      body:SingleChildScrollView(padding:const EdgeInsets.symmetric(horizontal:20),
        child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
          const SizedBox(height:16),
          _lbl('Medicine Name',senior),const SizedBox(height:8),
          TextField(controller:_nameC,decoration:const InputDecoration(hintText:'e.g. Vitamin D3')),
          const SizedBox(height:16),
          _lbl('Dosage',senior),const SizedBox(height:8),
          TextField(controller:_doseC,decoration:const InputDecoration(hintText:'e.g. 1000 IU capsule')),
          const SizedBox(height:16),
          _lbl('Note for family (optional)',senior),const SizedBox(height:8),
          TextField(controller:_noteC,decoration:const InputDecoration(hintText:'e.g. Take with food')),
          const SizedBox(height:16),
          _lbl('Time',senior),const SizedBox(height:8),
          GestureDetector(
            onTap:()async{
              final p=await showTimePicker(context:context,initialTime:TimeOfDay.now(),
                builder:(c,child)=>Theme(data:Theme.of(c).copyWith(colorScheme:const ColorScheme.light(primary:kPrimary)),child:child!));
              if(p!=null)setState(()=>_time=p);
            },
            child:Container(width:double.infinity,padding:EdgeInsets.symmetric(horizontal:16,vertical:senior?18:14),
              decoration:BoxDecoration(color:kWhite,borderRadius:BorderRadius.circular(12)),
              child:Row(children:[
                Icon(Icons.access_time_rounded,color:_time!=null?kPrimary:kLight,size:18),const SizedBox(width:10),
                Text(_time!=null?_time!.format(context):'Select time',
                  style:TextStyle(color:_time!=null?kDark:kLight,fontSize:senior?18:14)),
              ]))),
          const SizedBox(height:16),
          _lbl('Repeat',senior),const SizedBox(height:8),
          Container(padding:const EdgeInsets.all(4),decoration:BoxDecoration(color:kWhite,borderRadius:BorderRadius.circular(30)),
            child:Row(children:['Once','Daily','Weekly','Monthly'].map((opt){
              final bool sel=_repeat==opt;
              return Expanded(child:GestureDetector(onTap:()=>setState(()=>_repeat=opt),
                child:AnimatedContainer(duration:const Duration(milliseconds:200),
                  padding:EdgeInsets.symmetric(vertical:senior?14:10),
                  decoration:BoxDecoration(color:sel?kPrimary:Colors.transparent,borderRadius:BorderRadius.circular(26)),
                  child:Center(child:Text(opt,style:TextStyle(fontSize:senior?15:13,
                    fontWeight:sel?FontWeight.w700:FontWeight.w500,color:sel?kWhite:kMedium))))));
            }).toList())),
          const SizedBox(height:36),
          SizedBox(width:double.infinity,
            child:ElevatedButton(onPressed:_saving?null:_save,
              child:_saving?const SizedBox(width:22,height:22,child:CircularProgressIndicator(color:kWhite,strokeWidth:2)):const Text('Add Task'))),
          const SizedBox(height:24),
        ])));
  }
  Widget _lbl(String t,bool senior)=>Text(t,style:TextStyle(fontSize:senior?17:14,fontWeight:FontWeight.w700,color:kDark));
}

// ══════════════════════════════════════════════════════════════
// ACTIVITIES
// ══════════════════════════════════════════════════════════════
class ActivitiesScreen extends StatelessWidget {
  const ActivitiesScreen({super.key});
  static const _items=[
    {'icon':Icons.medical_services_rounded,'label':'Prescriptions','em':false},
    {'icon':Icons.local_pharmacy_rounded,  'label':'Pharmacist',   'em':false},
    {'icon':Icons.edit_note_rounded,       'label':'Journal',      'em':false},
    {'icon':Icons.self_improvement_rounded,'label':'Meditation',   'em':false},
    {'icon':Icons.medication_liquid_rounded,'label':'Order Refills','em':false},
    {'icon':Icons.monitor_heart_rounded,   'label':'Vitals',       'em':false},
    {'icon':Icons.medical_information_rounded,'label':'Physician', 'em':false},
    {'icon':Icons.emergency_rounded,       'label':'Emergency',    'em':true},
  ];
  @override
  Widget build(BuildContext context) {
    final senior=StateScope.of(context).seniorMode;
    return Scaffold(backgroundColor:kBg,
      appBar:AppBar(
        leading:IconButton(icon:const Icon(Icons.arrow_back_ios_rounded,size:18),onPressed:()=>Navigator.pop(context)),
        title:Column(children:[const Text('Activities'),
          Text('PINKOFHEALTH',style:TextStyle(fontSize:10,color:kPrimary,fontWeight:FontWeight.w700,letterSpacing:1))])),
      body:Padding(padding:const EdgeInsets.all(16),
        child:GridView.builder(
          gridDelegate:SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount:2,crossAxisSpacing:12,mainAxisSpacing:12,childAspectRatio:senior?1.0:1.1),
          itemCount:_items.length,
          itemBuilder:(ctx,i){
            final item=_items[i];final isEm=item['em'] as bool;
            return GestureDetector(
              onTap:(){if(isEm)showDialog(context:ctx,builder:(_)=>AlertDialog(
                title:const Text('Emergency'),
                content:const Text('Call emergency services?'),
                actions:[
                  TextButton(onPressed:()=>Navigator.pop(ctx),child:const Text('Cancel')),
                  ElevatedButton(onPressed:()=>Navigator.pop(ctx),
                    style:ElevatedButton.styleFrom(backgroundColor:kPrimary),child:const Text('Call Now')),
                ]));},
              child:Container(decoration:BoxDecoration(color:kWhite,borderRadius:BorderRadius.circular(20),
                boxShadow:[BoxShadow(color:Colors.black.withOpacity(0.04),blurRadius:10,offset:const Offset(0,2))]),
                child:Column(mainAxisAlignment:MainAxisAlignment.center,children:[
                  Container(width:senior?68:54,height:senior?68:54,
                    decoration:BoxDecoration(color:isEm?kPrimary.withOpacity(0.1):kPinkSoft,shape:BoxShape.circle),
                    child:Icon(item['icon'] as IconData,color:kPrimary,size:senior?34:26)),
                  const SizedBox(height:12),
                  Text(item['label'] as String,style:TextStyle(fontSize:senior?16:14,fontWeight:FontWeight.w700,color:isEm?kPrimary:kDark)),
                ])));
          })));
  }
}

// ══════════════════════════════════════════════════════════════
// FAMILY PAGE
// ══════════════════════════════════════════════════════════════
class FamilyPage extends StatefulWidget {
  const FamilyPage({super.key});
  @override State<FamilyPage> createState()=>_FamilyState();
}
class _FamilyState extends State<FamilyPage>{
  final _msgC=TextEditingController();
  String _cat='GENERAL';
  final _cats=['GENERAL','MEDICATION','PHYSICAL ACTIVITY','VITALS'];
  @override void dispose(){_msgC.dispose();super.dispose();}

  void _post(){
    if(_msgC.text.trim().isEmpty)return;
    StateScope.of(context).addLog(_msgC.text.trim(),_cat);
    _msgC.clear();FocusScope.of(context).unfocus();
  }

  @override
  Widget build(BuildContext context){
    final st=StateScope.of(context);final senior=st.seniorMode;
    return Scaffold(backgroundColor:kBg,
      appBar:AppBar(title:Column(children:[const Text('Family Circle'),
        Text('PINKOFHEALTH',style:TextStyle(fontSize:10,color:kPrimary,fontWeight:FontWeight.w700,letterSpacing:1))])),
      body:Column(children:[
        Expanded(child:SingleChildScrollView(padding:const EdgeInsets.symmetric(horizontal:20),
          child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
            const SizedBox(height:8),
            Text('Active Circle',style:TextStyle(fontSize:senior?20:16,fontWeight:FontWeight.w700,color:kDark)),
            const SizedBox(height:12),
            Row(children:[
              ...[st.user?.initials??'Y','D','G'].map((init)=>Padding(padding:const EdgeInsets.only(right:14),
                child:Column(children:[
                  CircleAvatar(radius:senior?32:28,backgroundColor:kPinkMed,
                    child:Text(init,style:TextStyle(fontSize:senior?22:18,fontWeight:FontWeight.w700,color:kPrimary))),
                  const SizedBox(height:6),
                  Text(init==(st.user?.initials??'Y')?'You':init=='D'?'Dad':'Dr.',
                    style:TextStyle(fontSize:senior?13:11,color:kMedium)),
                ]))),
              Column(children:[
                Container(width:senior?64:56,height:senior?64:56,
                  decoration:BoxDecoration(shape:BoxShape.circle,border:Border.all(color:kPrimary,width:2),color:kPinkSoft),
                  child:Icon(Icons.add,color:kPrimary,size:senior?30:24)),
                const SizedBox(height:6),
                Text('Invite',style:TextStyle(fontSize:senior?13:11,color:kPrimary)),
              ]),
            ]),
            const SizedBox(height:24),
            Row(mainAxisAlignment:MainAxisAlignment.spaceBetween,children:[
              Text('Care Log',style:TextStyle(fontSize:senior?20:16,fontWeight:FontWeight.w700,color:kDark)),
              Container(padding:const EdgeInsets.symmetric(horizontal:12,vertical:5),
                decoration:BoxDecoration(color:kPinkSoft,borderRadius:BorderRadius.circular(20)),
                child:Text('TODAY',style:TextStyle(fontSize:senior?13:11,fontWeight:FontWeight.w700,color:kPrimary))),
            ]),
            const SizedBox(height:12),
            if(st.logs.isEmpty)Padding(padding:const EdgeInsets.symmetric(vertical:24),
              child:Center(child:Text('No care updates yet.',style:TextStyle(color:kMedium,fontSize:senior?16:14))))
            else...st.logs.map((l)=>_logEntry(l,senior)),
            const SizedBox(height:16),
          ]))),
        Container(padding:const EdgeInsets.fromLTRB(16,10,16,20),
          decoration:BoxDecoration(color:kWhite,
            boxShadow:[BoxShadow(color:Colors.black.withOpacity(0.05),blurRadius:10,offset:const Offset(0,-2))]),
          child:Column(children:[
            SingleChildScrollView(scrollDirection:Axis.horizontal,
              child:Row(children:_cats.map((c){
                final sel=_cat==c;
                return GestureDetector(onTap:()=>setState(()=>_cat=c),
                  child:Container(margin:const EdgeInsets.only(right:8),
                    padding:const EdgeInsets.symmetric(horizontal:12,vertical:5),
                    decoration:BoxDecoration(color:sel?kPrimary:kPinkSoft,borderRadius:BorderRadius.circular(20)),
                    child:Text(c,style:TextStyle(fontSize:senior?13:11,fontWeight:FontWeight.w600,color:sel?kWhite:kPrimary))));
              }).toList())),
            const SizedBox(height:10),
            Row(children:[
              Expanded(child:TextField(controller:_msgC,
                style:TextStyle(fontSize:senior?18:14),
                decoration:InputDecoration(hintText:'Share a care update...',
                  hintStyle:TextStyle(color:kLight,fontSize:senior?18:14),
                  filled:true,fillColor:kBg,
                  border:OutlineInputBorder(borderRadius:BorderRadius.circular(30),borderSide:BorderSide.none),
                  contentPadding:EdgeInsets.symmetric(horizontal:16,vertical:senior?16:12)))),
              const SizedBox(width:10),
              GestureDetector(onTap:_post,
                child:Container(width:senior?52:44,height:senior?52:44,
                  decoration:const BoxDecoration(color:kPrimary,shape:BoxShape.circle),
                  child:Icon(Icons.send_rounded,color:kWhite,size:senior?22:18))),
            ]),
          ])),
      ]));
  }

  Widget _logEntry(CareLog log,bool senior){
    IconData icon;
    switch(log.category){
      case 'PHYSICAL ACTIVITY':icon=Icons.directions_walk_rounded;break;
      case 'MEDICATION':icon=Icons.medication_rounded;break;
      case 'VITALS':icon=Icons.monitor_heart_rounded;break;
      default:icon=Icons.info_rounded;
    }
    return Padding(padding:const EdgeInsets.only(bottom:12),
      child:Row(crossAxisAlignment:CrossAxisAlignment.start,children:[
        CircleAvatar(radius:senior?24:20,backgroundColor:kPinkMed,
          child:Text(log.sender[0].toUpperCase(),style:TextStyle(fontSize:senior?18:14,fontWeight:FontWeight.w700,color:kPrimary))),
        const SizedBox(width:12),
        Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
          Row(children:[
            Text(log.sender,style:TextStyle(fontSize:senior?16:14,fontWeight:FontWeight.w700,color:kDark)),
            const Spacer(),
            Text(log.time,style:TextStyle(fontSize:senior?13:11,color:kLight)),
          ]),
          const SizedBox(height:6),
          Container(padding:const EdgeInsets.all(12),decoration:BoxDecoration(color:kWhite,borderRadius:BorderRadius.circular(14)),
            child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
              Row(children:[Icon(icon,size:senior?18:14,color:kPrimary),const SizedBox(width:6),
                Text(log.category,style:TextStyle(fontSize:senior?13:10,fontWeight:FontWeight.w700,color:kPrimary,letterSpacing:0.5))]),
              const SizedBox(height:6),
              Text(log.message,style:TextStyle(fontSize:senior?16:13,color:kDark,height:1.4)),
            ])),
        ])),
      ]));
  }
}

// ══════════════════════════════════════════════════════════════
// SETTINGS  — Senior Mode fully wired
// ══════════════════════════════════════════════════════════════
class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});
  @override
  Widget build(BuildContext context){
    final st=StateScope.of(context);final user=st.user;final senior=st.seniorMode;
    return Scaffold(backgroundColor:kBg,
      appBar:AppBar(title:Column(children:[const Text('Settings'),
        Text('PINKOFHEALTH',style:TextStyle(fontSize:10,color:kPrimary,fontWeight:FontWeight.w700,letterSpacing:1))])),
      body:SingleChildScrollView(padding:const EdgeInsets.symmetric(horizontal:20),
        child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
          const SizedBox(height:8),
          // Profile card
          Container(padding:const EdgeInsets.all(16),decoration:BoxDecoration(color:kWhite,borderRadius:BorderRadius.circular(16)),
            child:Row(children:[
              CircleAvatar(radius:senior?34:28,backgroundColor:kPinkMed,
                child:Text(user?.initials??'U',style:TextStyle(fontSize:senior?26:22,fontWeight:FontWeight.w700,color:kPrimary))),
              const SizedBox(width:14),
              Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
                Text(user?.name??'User',style:TextStyle(fontSize:senior?20:16,fontWeight:FontWeight.w700,color:kDark)),
                Text(user?.email??'',style:TextStyle(fontSize:senior?15:12,color:kMedium),overflow:TextOverflow.ellipsis),
                Container(margin:const EdgeInsets.only(top:4),padding:const EdgeInsets.symmetric(horizontal:8,vertical:3),
                  decoration:BoxDecoration(color:kPinkSoft,borderRadius:BorderRadius.circular(10)),
                  child:Text((user?.role??'family').toUpperCase(),
                    style:TextStyle(fontSize:senior?12:10,fontWeight:FontWeight.w700,color:kPrimary))),
              ])),
            ])),
          const SizedBox(height:16),
          // ── SENIOR MODE ──
          Container(padding:const EdgeInsets.all(16),
            decoration:BoxDecoration(
              color:senior?kPinkSoft:kWhite,
              borderRadius:BorderRadius.circular(16),
              border:Border.all(color:senior?kPinkMed:Colors.transparent,width:1.5)),
            child:Row(children:[
              Container(padding:const EdgeInsets.all(10),
                decoration:BoxDecoration(color:senior?kPrimary.withOpacity(0.12):kBg,shape:BoxShape.circle),
                child:Icon(Icons.accessibility_new_rounded,color:senior?kPrimary:kLight,size:senior?28:22)),
              const SizedBox(width:12),
              Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
                Text('Senior Mode',style:TextStyle(fontSize:senior?20:16,fontWeight:FontWeight.w700,color:kDark)),
                const SizedBox(height:2),
                Text('Bigger text, larger buttons, easier navigation.',
                  style:TextStyle(fontSize:senior?14:12,color:kMedium)),
              ])),
              Transform.scale(scale:senior?1.3:1.0,
                child:Switch(value:senior,onChanged:(v)=>st.toggleSenior(v),activeColor:kPrimary)),
            ])),
          if(senior)...[
            const SizedBox(height:8),
            Container(padding:const EdgeInsets.symmetric(horizontal:14,vertical:10),
              decoration:BoxDecoration(color:kPrimary.withOpacity(0.08),borderRadius:BorderRadius.circular(10)),
              child:const Row(children:[
                Icon(Icons.check_circle_rounded,color:kPrimary,size:16),const SizedBox(width:8),
                Text('Senior Mode is ON — everything is bigger!',
                  style:TextStyle(fontSize:13,color:kPrimary,fontWeight:FontWeight.w600)),
              ])),
          ],
          const SizedBox(height:24),
          _sh('ACCOUNT & SAFETY',senior),const SizedBox(height:10),
          _grp([_R(Icons.person_outline_rounded,'My Profile','Edit personal info',senior),
                _R(Icons.people_outline_rounded,'Trusted Contacts','Manage family and emergency alerts',senior)]),
          const SizedBox(height:20),
          _sh('PREFERENCES',senior),const SizedBox(height:10),
          _grp([_R(Icons.notifications_none_rounded,'Notifications','Medication and care reminders',senior),
                _R(Icons.text_fields_rounded,'Accessibility','Large text and high contrast',senior)]),
          const SizedBox(height:20),
          _sh('SUPPORT',senior),const SizedBox(height:10),
          _grp([_R(Icons.help_outline_rounded,'Help Center','',senior),
                _R(Icons.shield_outlined,'Privacy Policy','',senior)]),
          const SizedBox(height:24),
          GestureDetector(
            onTap:()=>showDialog(context:context,builder:(_)=>AlertDialog(
              title:Text('Log Out',style:TextStyle(fontSize:senior?22:18)),
              content:Text('Are you sure?',style:TextStyle(fontSize:senior?18:14)),
              actions:[
                TextButton(onPressed:()=>Navigator.pop(context),child:const Text('Cancel')),
                ElevatedButton(
                  onPressed:(){Navigator.pop(context);st.signOut();Navigator.of(context).pushAndRemoveUntil(
                    MaterialPageRoute(builder:(_)=>const LoginScreen()),(_)=>false);},
                  style:ElevatedButton.styleFrom(backgroundColor:kPrimary),
                  child:const Text('Log Out')),
              ])),
            child:Container(width:double.infinity,padding:EdgeInsets.symmetric(vertical:senior?20:16),
              decoration:BoxDecoration(color:kWhite,borderRadius:BorderRadius.circular(30),
                border:Border.all(color:kPinkMed)),
              child:Center(child:Text('Log Out',style:TextStyle(fontSize:senior?20:16,fontWeight:FontWeight.w700,color:kPrimary))))),
          const SizedBox(height:32),
        ])));
  }
  Widget _sh(String t,bool senior)=>Text(t,style:TextStyle(fontSize:senior?13:11,fontWeight:FontWeight.w700,color:kPrimary,letterSpacing:1));
  Widget _grp(List<_R> rows)=>Container(decoration:BoxDecoration(color:kWhite,borderRadius:BorderRadius.circular(16)),
    child:Column(children:rows.asMap().entries.map((e){
      final isLast=e.key==rows.length-1;
      return Column(children:[
        Padding(padding:const EdgeInsets.symmetric(horizontal:16,vertical:12),
          child:Row(children:[
            Container(width:e.value.s?44:38,height:e.value.s?44:38,
              decoration:BoxDecoration(color:kPinkSoft,borderRadius:BorderRadius.circular(10)),
              child:Icon(e.value.icon,color:kPrimary,size:e.value.s?22:18)),
            const SizedBox(width:14),
            Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
              Text(e.value.title,style:TextStyle(fontSize:e.value.s?18:14,fontWeight:FontWeight.w600,color:kDark)),
              if(e.value.sub.isNotEmpty)Text(e.value.sub,style:TextStyle(fontSize:e.value.s?14:12,color:kMedium),maxLines:1,overflow:TextOverflow.ellipsis),
            ])),
            const Icon(Icons.arrow_forward_ios_rounded,size:14,color:kLight),
          ])),
        if(!isLast)const Padding(padding:EdgeInsets.symmetric(horizontal:16),child:Divider(height:1,color:Color(0xFFF3F4F6))),
      ]);
    }).toList()));
}
class _R{final IconData icon;final String title,sub;final bool s;const _R(this.icon,this.title,this.sub,this.s);}
