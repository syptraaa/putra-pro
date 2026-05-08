import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:salomon_bottom_bar/salomon_bottom_bar.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ),
  );
  runApp(const MyApp());
}

// ─────────────────────────────────────────────
// THEME & CONSTANTS
// ─────────────────────────────────────────────
class AppTheme {
  static const Color primary   = Color(0xFF1A237E);
  static const Color accent    = Color(0xFF7C4DFF);
  static const Color secondary = Color(0xFF00BCD4);
  static const Color gold      = Color(0xFFFFD54F);
  static const Color surface   = Color(0xFFF5F5FF);
  static const Color cardBg    = Colors.white;

  static const gradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF1A237E), Color(0xFF283593), Color(0xFF7C4DFF)],
    stops: [0.0, 0.5, 1.0],
  );

  static const cardShadow = [
    BoxShadow(color: Color(0x14000000), blurRadius: 20, offset: Offset(0, 8)),
    BoxShadow(color: Color(0x08000000), blurRadius: 6,  offset: Offset(0, 2)),
  ];
}

// ─────────────────────────────────────────────
// MODEL PERTEMUAN
// ─────────────────────────────────────────────
class PertemuanItem {
  String judul;
  String desc;
  List<String> materi;
  String outputDesc;
  final String num;
  final IconData icon;
  final Color color;
  final SimType simType;

  PertemuanItem({
    required this.num,
    required this.judul,
    required this.desc,
    required this.materi,
    required this.outputDesc,
    required this.icon,
    required this.color,
    required this.simType,
  });
}

enum SimType { hello, counter, layout, navigation, listgrid, form, bottomnav }

// ─────────────────────────────────────────────
// MODEL PROFIL
// ─────────────────────────────────────────────
class ProfileData extends ChangeNotifier {
  String nama        = 'AZIZ NUR SAPUTRA';
  String nim         = '241011700765';
  String kelas       = '04SIFP009';
  String prodi       = 'Sistem Informasi S-1';
  String universitas = 'Universitas Pamulang';
  Uint8List? fotoBytes; // ← ganti File? menjadi Uint8List?

  void update({String? nama, String? nim, String? kelas,
               String? prodi, String? universitas, Uint8List? fotoBytes}) {
    if (nama        != null) this.nama        = nama;
    if (nim         != null) this.nim         = nim;
    if (kelas       != null) this.kelas       = kelas;
    if (prodi       != null) this.prodi       = prodi;
    if (universitas != null) this.universitas = universitas;
    if (fotoBytes   != null) this.fotoBytes   = fotoBytes;
    notifyListeners();
  }
}

// ─────────────────────────────────────────────
// MODEL PERTEMUAN (ChangeNotifier)
// ─────────────────────────────────────────────
class PertemuanData extends ChangeNotifier {
  final List<PertemuanItem> items = [
    PertemuanItem(
      num: '01',
      judul: 'Pengenalan Flutter & Dart',
      desc: 'Setup environment, struktur project, dan widget dasar Flutter. Belajar cara membuat project pertama dan memahami konsep dasar Flutter framework.',
      icon: Icons.rocket_launch_rounded,
      color: const Color(0xFF1A237E),
      simType: SimType.hello,
      materi: [
        'Instalasi Flutter SDK dan Android Studio',
        'Struktur folder project Flutter',
        'Widget dasar: Text, Container, Row, Column',
        'Hot reload dan hot restart',
        'Dart syntax dasar',
      ],
      outputDesc: 'Menampilkan layar dengan ikon Flutter, teks "Hello, Flutter!", dan subtitle. AppBar berwarna indigo dengan judul "Pertemuan 1".',
    ),
    PertemuanItem(
      num: '02',
      judul: 'Stateless & Stateful Widget',
      desc: 'Memahami perbedaan Stateless dan Stateful Widget serta cara mengelola state dasar menggunakan setState untuk update UI secara dinamis.',
      icon: Icons.widgets_rounded,
      color: const Color(0xFF6A1B9A),
      simType: SimType.counter,
      materi: [
        'Pengertian Stateless Widget',
        'Pengertian Stateful Widget dan State',
        'Penggunaan setState()',
        'Lifecycle widget Flutter',
        'Kapan menggunakan Stateless vs Stateful',
      ],
      outputDesc: 'Aplikasi counter dengan tombol + dan -. Nilai counter ditampilkan besar di tengah layar dan berubah setiap tombol ditekan menggunakan setState().',
    ),
    PertemuanItem(
      num: '03',
      judul: 'Layout & Widget Dasar',
      desc: 'Mempelajari berbagai widget layout Flutter: Row, Column, Stack, Container, Padding, Expanded, dan widget dasar lainnya untuk membangun UI yang responsif.',
      icon: Icons.grid_view_rounded,
      color: const Color(0xFF00695C),
      simType: SimType.layout,
      materi: [
        'Row dan Column dengan MainAxisAlignment',
        'Stack dan Positioned widget',
        'Container dengan BoxDecoration',
        'Padding dan Margin',
        'Expanded dan Flexible',
        'SizedBox dan Spacer',
      ],
      outputDesc: 'Menampilkan contoh Row dengan 3 box berwarna, dan Stack widget dengan gradien + teks Positioned. Semua menggunakan padding dan border radius.',
    ),
    PertemuanItem(
      num: '04',
      judul: 'Navigation & Routing',
      desc: 'Belajar navigasi antar halaman menggunakan Navigator, push/pop, named routes, dan cara passing data antar halaman di Flutter.',
      icon: Icons.map_rounded,
      color: const Color(0xFFE65100),
      simType: SimType.navigation,
      materi: [
        'Navigator.push() dan Navigator.pop()',
        'Named routes dengan MaterialApp',
        'Passing data ke halaman baru',
        'Menerima data dari halaman sebelumnya',
        'Navigator.pushReplacement()',
        'WillPopScope untuk intercept back button',
      ],
      outputDesc: 'Dua halaman: HomePage dengan tombol navigasi, dan DetailPage yang menerima dan menampilkan data (nama & level) yang dikirim dari halaman pertama via arguments.',
    ),
    PertemuanItem(
      num: '05',
      judul: 'ListView & GridView',
      desc: 'Menampilkan daftar data dinamis menggunakan ListView.builder dan GridView.builder dengan scroll yang efisien untuk jumlah data yang banyak.',
      icon: Icons.format_list_bulleted_rounded,
      color: const Color(0xFF2E7D32),
      simType: SimType.listgrid,
      materi: [
        'ListView dan ListView.builder',
        'GridView dan GridView.builder',
        'ListTile widget',
        'GridView.count dan GridView.extent',
        'Scroll controller',
        'Pull to refresh dengan RefreshIndicator',
      ],
      outputDesc: 'Tampilan dengan TabBar 2 tab: tab pertama ListView dengan 20 item (ListTile + CircleAvatar), tab kedua GridView 2 kolom dengan card per item.',
    ),
    PertemuanItem(
      num: '06',
      judul: 'Form & Input',
      desc: 'Membuat form input yang lengkap dengan validasi, TextField berbagai jenis, dropdown, checkbox, radio button, dan pengelolaan form menggunakan GlobalKey.',
      icon: Icons.edit_note_rounded,
      color: const Color(0xFFC62828),
      simType: SimType.form,
      materi: [
        'TextField dan TextEditingController',
        'Form widget dan GlobalKey<FormState>',
        'Validator function',
        'DropdownButtonFormField',
        'Checkbox dan Radio widget',
        'Date picker dan Time picker',
      ],
      outputDesc: 'Form registrasi dengan validasi: field nama (tidak boleh kosong), email (harus mengandung @), dropdown gender, checkbox persetujuan, dan hasil input ditampilkan setelah submit.',
    ),
    PertemuanItem(
      num: '07',
      judul: 'Package & Bottom Navigation',
      desc: 'Menggunakan package dari pub.dev, implementasi salomon_bottom_bar untuk navigasi tab yang cantik, serta manajemen state sederhana antar halaman.',
      icon: Icons.inventory_2_rounded,
      color: const Color(0xFF00838F),
      simType: SimType.bottomnav,
      materi: [
        'Menambahkan package di pubspec.yaml',
        'import dan penggunaan package',
        'salomon_bottom_bar implementasi',
        'BottomNavigationBar standar Flutter',
        'State management antar tab',
        'AnimatedSwitcher untuk transisi halaman',
      ],
      outputDesc: 'Aplikasi dengan 3 tab menggunakan salomon_bottom_bar. Setiap tab menampilkan konten berbeda dengan transisi AnimatedSwitcher. Bottom bar mengambang dengan shadow dan border radius.',
    ),
  ];

  void updateItem(int index, {String? judul, String? desc,
      String? outputDesc, List<String>? materi}) {
    if (judul      != null) items[index].judul      = judul;
    if (desc       != null) items[index].desc       = desc;
    if (outputDesc != null) items[index].outputDesc = outputDesc;
    if (materi     != null) items[index].materi     = materi;
    notifyListeners();
  }
}

// ─────────────────────────────────────────────
// PROVIDER (tanpa package)
// ─────────────────────────────────────────────
class ChangeNotifierProvider<T extends ChangeNotifier> extends StatefulWidget {
  final T data;
  final Widget child;
  const ChangeNotifierProvider({super.key, required this.data, required this.child});

  static T of<T extends ChangeNotifier>(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<_InheritedProvider<T>>()!.data;

  @override
  State<ChangeNotifierProvider<T>> createState() => _CNPState<T>();
}

class _CNPState<T extends ChangeNotifier> extends State<ChangeNotifierProvider<T>> {
  @override void initState() { super.initState(); widget.data.addListener(_r); }
  void _r() => setState(() {});
  @override void dispose() { widget.data.removeListener(_r); super.dispose(); }
  @override Widget build(BuildContext context) =>
      _InheritedProvider(data: widget.data, child: widget.child);
}

class _InheritedProvider<T> extends InheritedWidget {
  final T data;
  const _InheritedProvider({required this.data, required super.child});
  @override bool updateShouldNotify(_InheritedProvider<T> old) => true;
}

// ─────────────────────────────────────────────
// APP ROOT
// ─────────────────────────────────────────────
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'UTS Mobile Programming',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppTheme.primary,
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        fontFamily: 'Poppins',
      ),
      home: ChangeNotifierProvider<ProfileData>(
        data: ProfileData(),
        child: ChangeNotifierProvider<PertemuanData>(
          data: PertemuanData(),
          child: const MainPage(),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// MAIN PAGE (Bottom Nav)
// ─────────────────────────────────────────────
class MainPage extends StatefulWidget {
  const MainPage({super.key});
  @override State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _index = 0;

  final _pages = const [ListPertemuanPage(), ProfilePage()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        transitionBuilder: (child, anim) =>
            FadeTransition(opacity: anim, child: child),
        child: KeyedSubtree(key: ValueKey(_index), child: _pages[_index]),
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildBottomNav() {
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 0, 20, 24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(32),
        boxShadow: const [
          BoxShadow(color: Color(0x1A1A237E), blurRadius: 30, offset: Offset(0, 10)),
          BoxShadow(color: Color(0x10000000), blurRadius: 10, offset: Offset(0, 4)),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(32),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
          child: SalomonBottomBar(
            currentIndex: _index,
            onTap: (i) => setState(() => _index = i),
            selectedItemColor: AppTheme.primary,
            unselectedItemColor: Colors.grey.shade400,
            margin: EdgeInsets.zero,
            items: [
              SalomonBottomBarItem(
                icon: const Icon(Icons.menu_book_rounded),
                title: const Text('Pertemuan',
                    style: TextStyle(fontWeight: FontWeight.w700)),
                selectedColor: AppTheme.primary,
              ),
              SalomonBottomBarItem(
                icon: const Icon(Icons.person_rounded),
                title: const Text('Profil',
                    style: TextStyle(fontWeight: FontWeight.w700)),
                selectedColor: AppTheme.accent,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// HALAMAN LIST PERTEMUAN
// ─────────────────────────────────────────────
class ListPertemuanPage extends StatelessWidget {
  const ListPertemuanPage({super.key});

  @override
  Widget build(BuildContext context) {
    final data = ChangeNotifierProvider.of<PertemuanData>(context);

    return Scaffold(
      backgroundColor: AppTheme.surface,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          _buildAppBar(context),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 120),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (ctx, i) => _PertemuanCard(
                  item: data.items[i],
                  index: i,
                  pertemuanData: data,
                ),
                childCount: data.items.length,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAppBar(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 200,
      floating: false,
      pinned: true,
      elevation: 0,
      backgroundColor: AppTheme.primary,
      systemOverlayStyle: SystemUiOverlayStyle.light,
      flexibleSpace: FlexibleSpaceBar(
        background: Container(
          decoration: const BoxDecoration(gradient: AppTheme.gradient),
          child: Stack(
            children: [
              Positioned(right: -50, top: -50, child: _Circle(size: 220, opacity: 0.06)),
              Positioned(left: -30, bottom: -60, child: _Circle(size: 200, opacity: 0.05)),
              Positioned(right: 40, bottom: 30, child: _Circle(size: 80, opacity: 0.1)),
              Positioned.fill(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(24, 70, 24, 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                        decoration: BoxDecoration(
                          color: AppTheme.gold.withOpacity(0.25),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: AppTheme.gold.withOpacity(0.5)),
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.auto_stories_rounded, color: AppTheme.gold, size: 13),
                            SizedBox(width: 6),
                            Text('7 Pertemuan', style: TextStyle(
                              color: AppTheme.gold, fontSize: 11, fontWeight: FontWeight.w700,
                              letterSpacing: 0.5,
                            )),
                          ],
                        ),
                      ),
                      const SizedBox(height: 10),
                      const Text('Daftar Materi', style: TextStyle(
                        color: Colors.white70, fontSize: 13, letterSpacing: 2,
                        fontWeight: FontWeight.w500,
                      )),
                      const Text('Pertemuan', style: TextStyle(
                        color: Colors.white, fontSize: 30, fontWeight: FontWeight.w800,
                        letterSpacing: -0.5, height: 1.1,
                      )),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PertemuanCard extends StatefulWidget {
  final PertemuanItem item;
  final int index;
  final PertemuanData pertemuanData;
  const _PertemuanCard({required this.item, required this.index, required this.pertemuanData});
  @override State<_PertemuanCard> createState() => _PertemuanCardState();
}

class _PertemuanCardState extends State<_PertemuanCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _scale;
  late final Animation<double> _fade;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 600));
    _scale = CurvedAnimation(parent: _ctrl, curve: Curves.easeOutBack);
    _fade  = CurvedAnimation(parent: _ctrl, curve: Curves.easeOut);
    Future.delayed(Duration(milliseconds: 60 * widget.index), () {
      if (mounted) _ctrl.forward();
    });
  }

  @override void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final color = widget.item.color;
    final num   = widget.item.num;

    return FadeTransition(
      opacity: _fade,
      child: ScaleTransition(
        scale: Tween(begin: 0.85, end: 1.0).animate(_scale),
        child: _PressableCard(
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => ChangeNotifierProvider<PertemuanData>(
                data: widget.pertemuanData,
                child: DetailPertemuanPage(index: widget.index),
              ),
            ),
          ),
          child: Container(
            margin: const EdgeInsets.only(bottom: 14),
            decoration: BoxDecoration(
              color: AppTheme.cardBg,
              borderRadius: BorderRadius.circular(24),
              boxShadow: AppTheme.cardShadow,
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      Container(
                        width: 64, height: 64,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [color, color.withOpacity(0.65)],
                            begin: Alignment.topLeft, end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(color: color.withOpacity(0.35),
                              blurRadius: 12, offset: const Offset(0, 5)),
                          ],
                        ),
                        child: Icon(widget.item.icon, color: Colors.white, size: 28),
                      ),
                      Positioned(
                        top: 0, right: 0,
                        child: Container(
                          width: 22, height: 22,
                          decoration: BoxDecoration(
                            color: AppTheme.gold, shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 1.5),
                          ),
                          alignment: Alignment.center,
                          child: Text(num, style: const TextStyle(
                            fontSize: 8, fontWeight: FontWeight.w800,
                            color: Color(0xFF4A3000), letterSpacing: 0.2,
                          )),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(widget.item.judul, style: const TextStyle(
                          fontWeight: FontWeight.w800, color: Color(0xFF0D0D2B),
                          fontSize: 14.5, letterSpacing: -0.2,
                        )),
                        const SizedBox(height: 5),
                        Text(widget.item.desc, maxLines: 2, overflow: TextOverflow.ellipsis,
                          style: TextStyle(color: Colors.grey.shade500, fontSize: 12, height: 1.45)),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    width: 32, height: 32,
                    decoration: BoxDecoration(
                      color: color.withOpacity(0.08),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(Icons.arrow_forward_ios_rounded, color: color, size: 14),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// DETAIL PERTEMUAN PAGE
// ─────────────────────────────────────────────
class DetailPertemuanPage extends StatelessWidget {
  final int index;
  const DetailPertemuanPage({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    final data = ChangeNotifierProvider.of<PertemuanData>(context);
    final item = data.items[index];

    return Scaffold(
      backgroundColor: AppTheme.surface,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          // AppBar
          SliverAppBar(
            expandedHeight: 220,
            pinned: true,
            backgroundColor: item.color,
            systemOverlayStyle: SystemUiOverlayStyle.light,
            leading: Padding(
              padding: const EdgeInsets.all(8),
              child: GestureDetector(
                onTap: () => Navigator.pop(context),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.arrow_back_ios_new_rounded,
                    color: Colors.white, size: 18),
                ),
              ),
            ),
            actions: [
              Padding(
                padding: const EdgeInsets.only(right: 12),
                child: GestureDetector(
                  onTap: () => _openEditSheet(context, data, item, index),
                  child: Container(
                    padding: const EdgeInsets.all(9),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.white.withOpacity(0.3)),
                    ),
                    child: const Icon(Icons.edit_rounded, color: Colors.white, size: 18),
                  ),
                ),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [item.color, item.color.withOpacity(0.7)],
                    begin: Alignment.topLeft, end: Alignment.bottomRight,
                  ),
                ),
                child: Stack(
                  children: [
                    Positioned(right: -30, top: -30, child: _Circle(size: 180, opacity: 0.12)),
                    Positioned(left: -20, bottom: -20, child: _Circle(size: 140, opacity: 0.08)),
                    Positioned.fill(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(24, 80, 24, 24),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Container(
                              width: 60, height: 60,
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.2),
                                borderRadius: BorderRadius.circular(18),
                              ),
                              child: Icon(item.icon, color: Colors.white, size: 32),
                            ),
                            const SizedBox(height: 12),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.2),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text('Pertemuan ${item.num}', style: const TextStyle(
                                color: Colors.white70, fontSize: 12, fontWeight: FontWeight.w600,
                              )),
                            ),
                            const SizedBox(height: 6),
                            Text(item.judul, style: const TextStyle(
                              color: Colors.white, fontSize: 22,
                              fontWeight: FontWeight.w800, letterSpacing: -0.3,
                            )),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Content
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 40),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Deskripsi
                  _SectionHeader(title: 'Deskripsi', icon: Icons.info_outline_rounded, color: item.color),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      boxShadow: AppTheme.cardShadow,
                    ),
                    child: Text(item.desc, style: const TextStyle(
                      fontSize: 14, height: 1.65, color: Color(0xFF333355),
                    )),
                  ),
                  const SizedBox(height: 24),

                  // Materi
                  _SectionHeader(title: 'Poin Materi', icon: Icons.checklist_rounded, color: item.color),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      boxShadow: AppTheme.cardShadow,
                    ),
                    child: Column(
                      children: item.materi.asMap().entries.map((e) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: 26, height: 26,
                                decoration: BoxDecoration(
                                  color: item.color.withOpacity(0.12),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                alignment: Alignment.center,
                                child: Text('${e.key + 1}', style: TextStyle(
                                  fontSize: 11, fontWeight: FontWeight.w800,
                                  color: item.color,
                                )),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(e.value, style: const TextStyle(
                                  fontSize: 13.5, height: 1.5, color: Color(0xFF333355),
                                )),
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Simulator Interaktif
                  _SectionHeader(
                    title: 'Simulator Interaktif',
                    icon: Icons.phone_android_rounded,
                    color: item.color,
                  ),
                  const SizedBox(height: 12),
                  _SimulatorCard(item: item),
                  const SizedBox(height: 24),

                  // Output
                  _SectionHeader(title: 'Output / Hasil', icon: Icons.preview_rounded, color: item.color),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: item.color.withOpacity(0.2), width: 1.5),
                      boxShadow: AppTheme.cardShadow,
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 42, height: 42,
                          decoration: BoxDecoration(
                            color: item.color.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(Icons.preview_rounded, color: item.color, size: 22),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(item.outputDesc, style: const TextStyle(
                            fontSize: 13.5, height: 1.65, color: Color(0xFF333355),
                          )),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Edit Button
                  GestureDetector(
                    onTap: () => _openEditSheet(context, data, item, index),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [item.color, item.color.withOpacity(0.7)],
                          begin: Alignment.centerLeft, end: Alignment.centerRight,
                        ),
                        borderRadius: BorderRadius.circular(18),
                        boxShadow: [
                          BoxShadow(color: item.color.withOpacity(0.4),
                            blurRadius: 16, offset: const Offset(0, 6)),
                        ],
                      ),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.edit_rounded, color: Colors.white, size: 20),
                          SizedBox(width: 10),
                          Text('Edit Pertemuan Ini', style: TextStyle(
                            color: Colors.white, fontWeight: FontWeight.w800, fontSize: 16)),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _openEditSheet(BuildContext context, PertemuanData data,
      PertemuanItem item, int idx) {
    final cJudul  = TextEditingController(text: item.judul);
    final cDesc   = TextEditingController(text: item.desc);
    final cOutput = TextEditingController(text: item.outputDesc);

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => _EditPertemuanSheet(
        color: item.color,
        controllers: [cJudul, cDesc, cOutput],
        onSave: () {
          data.updateItem(
            idx,
            judul: cJudul.text.trim(),
            desc: cDesc.text.trim(),
            outputDesc: cOutput.text.trim(),
          );
          Navigator.pop(ctx);
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: const Row(children: [
              Icon(Icons.check_circle_rounded, color: Colors.white),
              SizedBox(width: 10),
              Text('Pertemuan berhasil diperbarui!',
                style: TextStyle(fontWeight: FontWeight.w600)),
            ]),
            backgroundColor: item.color,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            behavior: SnackBarBehavior.floating,
            margin: const EdgeInsets.all(16),
          ));
        },
      ),
    );
  }
}

// ─────────────────────────────────────────────
// SIMULATOR CARD WIDGET
// ─────────────────────────────────────────────
class _SimulatorCard extends StatelessWidget {
  final PertemuanItem item;
  const _SimulatorCard({required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: AppTheme.cardShadow,
        border: Border.all(color: item.color.withOpacity(0.15), width: 1),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: item.color.withOpacity(0.06),
                border: Border(bottom: BorderSide(color: item.color.withOpacity(0.1))),
              ),
              child: Row(
                children: [
                  Icon(Icons.play_circle_rounded, color: item.color, size: 18),
                  const SizedBox(width: 8),
                  Text('Output Interaktif – Pertemuan ${item.num}',
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700,
                      color: item.color, letterSpacing: 0.2)),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: item.color.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text('LIVE', style: TextStyle(
                      fontSize: 9, fontWeight: FontWeight.w800,
                      color: item.color, letterSpacing: 1,
                    )),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: _buildSimulator(item),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSimulator(PertemuanItem item) {
    switch (item.simType) {
      case SimType.hello:
        return _HelloSim(color: item.color);
      case SimType.counter:
        return _CounterSim(color: item.color);
      case SimType.layout:
        return _LayoutSim(color: item.color);
      case SimType.navigation:
        return _NavigationSim(color: item.color);
      case SimType.listgrid:
        return _ListGridSim(color: item.color);
      case SimType.form:
        return _FormSim(color: item.color);
      case SimType.bottomnav:
        return _BottomNavSim(color: item.color);
    }
  }
}

// ── Phone Frame wrapper ──────────────────────
class _PhoneFrame extends StatelessWidget {
  final Widget child;
  final String appBarTitle;
  final Color appBarColor;
  const _PhoneFrame({
    required this.child,
    required this.appBarTitle,
    required this.appBarColor,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 220,
        decoration: BoxDecoration(
          color: const Color(0xFF111111),
          borderRadius: BorderRadius.circular(32),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.3), blurRadius: 20, offset: const Offset(0, 8)),
          ],
        ),
        padding: const EdgeInsets.all(8),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(26),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                color: appBarColor,
                child: Row(children: [
                  Text(appBarTitle, style: const TextStyle(
                    color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600)),
                ]),
              ),
              Container(
                color: const Color(0xFFF5F5FF),
                child: child,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// SIM 1 – Hello Flutter
// ─────────────────────────────────────────────
class _HelloSim extends StatelessWidget {
  final Color color;
  const _HelloSim({required this.color});

  @override
  Widget build(BuildContext context) {
    return _PhoneFrame(
      appBarTitle: 'Pertemuan 1',
      appBarColor: const Color(0xFF3949AB),
      child: SizedBox(
        height: 260,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.flutter_dash, size: 64, color: Colors.blue.shade400),
              const SizedBox(height: 12),
              const Text('Hello, Flutter!', style: TextStyle(
                fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF1A237E))),
              const SizedBox(height: 6),
              Text('Selamat datang di Flutter',
                style: TextStyle(fontSize: 12, color: Colors.grey.shade600)),
            ],
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// SIM 2 – Counter (Stateful)
// ─────────────────────────────────────────────
class _CounterSim extends StatefulWidget {
  final Color color;
  const _CounterSim({required this.color});
  @override State<_CounterSim> createState() => _CounterSimState();
}
class _CounterSimState extends State<_CounterSim> {
  int _count = 0;
  @override
  Widget build(BuildContext context) {
    return _PhoneFrame(
      appBarTitle: 'Stateful Widget',
      appBarColor: const Color(0xFF7B1FA2),
      child: SizedBox(
        height: 260,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Counter Value:', style: TextStyle(fontSize: 12, color: Colors.grey.shade600)),
              const SizedBox(height: 4),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 150),
                transitionBuilder: (child, anim) =>
                    ScaleTransition(scale: anim, child: child),
                child: Text('$_count',
                  key: ValueKey(_count),
                  style: TextStyle(fontSize: 56, fontWeight: FontWeight.bold,
                    color: widget.color, height: 1.1)),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _SimFAB(
                    color: widget.color,
                    icon: Icons.remove,
                    onTap: () => setState(() { if (_count > 0) _count--; }),
                  ),
                  const SizedBox(width: 20),
                  _SimFAB(
                    color: widget.color,
                    icon: Icons.add,
                    onTap: () => setState(() => _count++),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text('Tekan + atau −', style: TextStyle(fontSize: 10, color: Colors.grey.shade500)),
            ],
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// SIM 3 – Layout
// ─────────────────────────────────────────────
class _LayoutSim extends StatelessWidget {
  final Color color;
  const _LayoutSim({required this.color});

  @override
  Widget build(BuildContext context) {
    return _PhoneFrame(
      appBarTitle: 'Layout Flutter',
      appBarColor: const Color(0xFF00796B),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Row widget', style: TextStyle(fontSize: 9, color: Colors.grey.shade500)),
            const SizedBox(height: 4),
            Row(
              children: [
                _LayoutBox('Box 1', const Color(0xFF009688)),
                const SizedBox(width: 6),
                _LayoutBox('Box 2', const Color(0xFF4CAF50)),
                const SizedBox(width: 6),
                _LayoutBox('Box 3', const Color(0xFF00BCD4)),
              ],
            ),
            const SizedBox(height: 10),
            Text('Stack widget', style: TextStyle(fontSize: 9, color: Colors.grey.shade500)),
            const SizedBox(height: 4),
            SizedBox(
              height: 70,
              child: Stack(
                children: [
                  Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(colors: [Color(0xFF009688), Color(0xFF00BCD4)]),
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                    ),
                  ),
                  const Positioned(top: 10, left: 10,
                    child: Text('Stack Widget', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600))),
                  Positioned(bottom: 8, right: 8,
                    child: Container(
                      padding: const EdgeInsets.all(5),
                      decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(6)),
                      child: const Icon(Icons.layers_rounded, color: Colors.white, size: 14),
                    )),
                ],
              ),
            ),
            const SizedBox(height: 10),
            Text('Expanded & Flexible', style: TextStyle(fontSize: 9, color: Colors.grey.shade500)),
            const SizedBox(height: 4),
            Row(
              children: [
                Expanded(flex: 2, child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(color: const Color(0xFFE0F2F1), borderRadius: BorderRadius.circular(6)),
                  child: const Text('Expanded (flex 2)', style: TextStyle(fontSize: 9, color: Color(0xFF00695C)), textAlign: TextAlign.center),
                )),
                const SizedBox(width: 6),
                Flexible(child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(color: const Color(0xFFB2EBF2), borderRadius: BorderRadius.circular(6)),
                  child: const Text('Flexible', style: TextStyle(fontSize: 9, color: Color(0xFF006064)), textAlign: TextAlign.center),
                )),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _LayoutBox extends StatelessWidget {
  final String label;
  final Color color;
  const _LayoutBox(this.label, this.color);
  @override
  Widget build(BuildContext context) => Expanded(
    child: Container(
      height: 36,
      decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(6)),
      alignment: Alignment.center,
      child: Text(label, style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w600)),
    ),
  );
}

// ─────────────────────────────────────────────
// SIM 4 – Navigation
// ─────────────────────────────────────────────
class _NavigationSim extends StatefulWidget {
  final Color color;
  const _NavigationSim({required this.color});
  @override State<_NavigationSim> createState() => _NavigationSimState();
}
class _NavigationSimState extends State<_NavigationSim> {
  bool _onDetail = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              children: [
                Text('Halaman Utama', style: TextStyle(fontSize: 10, color: Colors.grey.shade600)),
                const SizedBox(height: 4),
                _MiniPhone(
                  appBarColor: const Color(0xFFE64A19),
                  title: 'Halaman Utama',
                  child: Center(
                    child: GestureDetector(
                      onTap: () => setState(() => _onDetail = true),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                        decoration: BoxDecoration(
                          color: const Color(0xFFE64A19),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Text('Pergi ke Detail →',
                          style: TextStyle(color: Colors.white, fontSize: 10)),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.only(top: 60),
              child: AnimatedDefaultTextStyle(
                duration: const Duration(milliseconds: 300),
                style: TextStyle(
                  fontSize: 20,
                  color: _onDetail ? const Color(0xFFE64A19) : Colors.grey.shade400,
                ),
                child: const Text(' → '),
              ),
            ),
            Column(
              children: [
                Text('Halaman Detail', style: TextStyle(fontSize: 10, color: Colors.grey.shade600)),
                const SizedBox(height: 4),
                _MiniPhone(
                  appBarColor: const Color(0xFFFB8C00),
                  title: '← Detail',
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      AnimatedOpacity(
                        opacity: _onDetail ? 1.0 : 0.3,
                        duration: const Duration(milliseconds: 300),
                        child: Column(
                          children: [
                            const Text('Nama: Flutter Dev', style: TextStyle(fontSize: 10, color: Color(0xFF333355))),
                            const SizedBox(height: 4),
                            const Text('Level: Intermediate', style: TextStyle(fontSize: 10, color: Color(0xFF333355))),
                            const SizedBox(height: 10),
                            GestureDetector(
                              onTap: () => setState(() => _onDetail = false),
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFFB8C00),
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: const Text('← Kembali', style: TextStyle(color: Colors.white, fontSize: 9)),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 10),
        Text('Tekan tombol untuk simulasi navigasi',
          style: TextStyle(fontSize: 10, color: Colors.grey.shade500)),
      ],
    );
  }
}

class _MiniPhone extends StatelessWidget {
  final Color appBarColor;
  final String title;
  final Widget child;
  const _MiniPhone({required this.appBarColor, required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 130,
      decoration: BoxDecoration(
        color: const Color(0xFF222222),
        borderRadius: BorderRadius.circular(20),
      ),
      padding: const EdgeInsets.all(5),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              color: appBarColor,
              child: Row(children: [
                Text(title, style: const TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.w600)),
              ]),
            ),
            Container(
              height: 140,
              color: const Color(0xFFF5F5FF),
              child: child,
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// SIM 5 – ListView & GridView
// ─────────────────────────────────────────────
class _ListGridSim extends StatefulWidget {
  final Color color;
  const _ListGridSim({required this.color});
  @override State<_ListGridSim> createState() => _ListGridSimState();
}
class _ListGridSimState extends State<_ListGridSim> {
  bool _isGrid = false;
  final _colors = [
    const Color(0xFF4CAF50), const Color(0xFF2196F3),
    const Color(0xFFE91E63), const Color(0xFFFF9800), const Color(0xFF9C27B0),
  ];

  @override
  Widget build(BuildContext context) {
    return _PhoneFrame(
      appBarTitle: _isGrid ? '⊞ GridView' : '≡ ListView',
      appBarColor: const Color(0xFF2E7D32),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: () => setState(() => _isGrid = false),
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    color: !_isGrid ? const Color(0xFF2E7D32).withOpacity(0.15) : Colors.transparent,
                    child: Text('≡ List', textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 10,
                        color: !_isGrid ? const Color(0xFF2E7D32) : Colors.grey,
                        fontWeight: !_isGrid ? FontWeight.w700 : FontWeight.normal)),
                  ),
                ),
              ),
              Expanded(
                child: GestureDetector(
                  onTap: () => setState(() => _isGrid = true),
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    color: _isGrid ? const Color(0xFF2E7D32).withOpacity(0.15) : Colors.transparent,
                    child: Text('⊞ Grid', textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 10,
                        color: _isGrid ? const Color(0xFF2E7D32) : Colors.grey,
                        fontWeight: _isGrid ? FontWeight.w700 : FontWeight.normal)),
                  ),
                ),
              ),
            ],
          ),
          Container(height: 0.5, color: Colors.grey.shade200),
          SizedBox(
            height: 200,
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 250),
              child: _isGrid ? _buildGrid() : _buildList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildList() {
    return ListView.builder(
      key: const ValueKey('list'),
      padding: const EdgeInsets.all(6),
      itemCount: 5,
      itemBuilder: (ctx, i) => Container(
        margin: const EdgeInsets.only(bottom: 5),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: Colors.grey.shade200),
        ),
        child: Row(
          children: [
            CircleAvatar(radius: 14, backgroundColor: _colors[i],
              child: Text('${i+1}', style: const TextStyle(color: Colors.white, fontSize: 10))),
            const SizedBox(width: 8),
            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Item ${i+1}', style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600)),
              Text('Deskripsi item ${i+1}', style: TextStyle(fontSize: 9, color: Colors.grey.shade500)),
            ]),
            const Spacer(),
            Icon(Icons.chevron_right, size: 14, color: Colors.grey.shade400),
          ],
        ),
      ),
    );
  }

  Widget _buildGrid() {
    return GridView.builder(
      key: const ValueKey('grid'),
      padding: const EdgeInsets.all(6),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3, crossAxisSpacing: 5, mainAxisSpacing: 5, childAspectRatio: 1,
      ),
      itemCount: 6,
      itemBuilder: (ctx, i) => Container(
        decoration: BoxDecoration(
          color: Colors.white, borderRadius: BorderRadius.circular(8),
          border: Border.all(color: Colors.grey.shade200),
        ),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          CircleAvatar(radius: 12, backgroundColor: _colors[i % 5],
            child: Text('${i+1}', style: const TextStyle(color: Colors.white, fontSize: 9))),
          const SizedBox(height: 4),
          Text('Item ${i+1}', style: const TextStyle(fontSize: 9, fontWeight: FontWeight.w600)),
        ]),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// SIM 6 – Form & Input
// ─────────────────────────────────────────────
class _FormSim extends StatefulWidget {
  final Color color;
  const _FormSim({required this.color});
  @override State<_FormSim> createState() => _FormSimState();
}
class _FormSimState extends State<_FormSim> {
  final _namaCtrl  = TextEditingController();
  final _emailCtrl = TextEditingController();
  String _gender = 'Laki-laki';
  bool _agree = false;
  String _result = '';
  bool _error = false;

  bool get _emailValid => _emailCtrl.text.contains('@');
  bool get _formFilled => _namaCtrl.text.isNotEmpty && _emailValid;

  void _submit() {
    setState(() {
      if (_formFilled && _agree) {
        _result = '✅ Nama: ${_namaCtrl.text}\nEmail: ${_emailCtrl.text}\nGender: $_gender';
        _error = false;
      } else {
        _result = '⚠ Lengkapi form & centang persetujuan!';
        _error = true;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return _PhoneFrame(
      appBarTitle: 'Form & Input',
      appBarColor: const Color(0xFFC62828),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            _SimField(controller: _namaCtrl, hint: 'Nama Lengkap',
              onChanged: (_) => setState(() {})),
            const SizedBox(height: 6),
            _SimField(controller: _emailCtrl, hint: 'Email',
              onChanged: (_) => setState(() {}),
              error: _emailCtrl.text.isNotEmpty && !_emailValid ? 'Email tidak valid' : null),
            const SizedBox(height: 6),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(6),
                color: Colors.white,
              ),
              child: DropdownButton<String>(
                value: _gender,
                isExpanded: true,
                isDense: true,
                underline: const SizedBox(),
                style: const TextStyle(fontSize: 10, color: Color(0xFF333355)),
                items: ['Laki-laki', 'Perempuan'].map((g) =>
                  DropdownMenuItem(value: g, child: Text(g))).toList(),
                onChanged: (v) => setState(() => _gender = v!),
              ),
            ),
            const SizedBox(height: 6),
            GestureDetector(
              onTap: () => setState(() => _agree = !_agree),
              child: Row(
                children: [
                  Container(
                    width: 16, height: 16,
                    decoration: BoxDecoration(
                      color: _agree ? const Color(0xFFC62828) : Colors.white,
                      border: Border.all(color: const Color(0xFFC62828)),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: _agree ? const Icon(Icons.check, color: Colors.white, size: 11) : null,
                  ),
                  const SizedBox(width: 6),
                  const Text('Setuju syarat & ketentuan', style: TextStyle(fontSize: 10)),
                ],
              ),
            ),
            const SizedBox(height: 8),
            GestureDetector(
              onTap: _submit,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 8),
                decoration: BoxDecoration(
                  color: (_formFilled && _agree)
                    ? const Color(0xFFC62828)
                    : const Color(0xFFC62828).withOpacity(0.4),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Text('Daftar Sekarang', textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w600)),
              ),
            ),
            if (_result.isNotEmpty) ...[
              const SizedBox(height: 8),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: _error ? const Color(0xFFFFEBEE) : const Color(0xFFE8F5E9),
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(color: _error ? Colors.red.shade200 : Colors.green.shade300),
                ),
                child: Text(_result, style: TextStyle(
                  fontSize: 9, color: _error ? const Color(0xFFC62828) : const Color(0xFF2E7D32))),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _SimField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final ValueChanged<String> onChanged;
  final String? error;
  const _SimField({required this.controller, required this.hint,
    required this.onChanged, this.error});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: error != null ? Colors.red : Colors.grey.shade300),
            borderRadius: BorderRadius.circular(6),
          ),
          child: TextField(
            controller: controller,
            onChanged: onChanged,
            style: const TextStyle(fontSize: 11),
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: TextStyle(fontSize: 10, color: Colors.grey.shade400),
              isDense: true,
              contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
              border: InputBorder.none,
            ),
          ),
        ),
        if (error != null)
          Padding(
            padding: const EdgeInsets.only(top: 2, left: 4),
            child: Text(error!, style: const TextStyle(fontSize: 9, color: Colors.red)),
          ),
      ],
    );
  }
}

// ─────────────────────────────────────────────
// SIM 7 – Bottom Navigation
// ─────────────────────────────────────────────
class _BottomNavSim extends StatefulWidget {
  final Color color;
  const _BottomNavSim({required this.color});
  @override State<_BottomNavSim> createState() => _BottomNavSimState();
}
class _BottomNavSimState extends State<_BottomNavSim> {
  int _tab = 0;
  final _tabs = [
    {'emoji': '🏠', 'label': 'Beranda'},
    {'emoji': '🔍', 'label': 'Cari'},
    {'emoji': '👤', 'label': 'Profil'},
  ];

  @override
  Widget build(BuildContext context) {
    return _PhoneFrame(
      appBarTitle: 'Salomon Bottom Bar',
      appBarColor: const Color(0xFF00838F),
      child: Column(
        children: [
          SizedBox(
            height: 200,
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 250),
              child: Center(
                key: ValueKey(_tab),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(_tabs[_tab]['emoji']!, style: const TextStyle(fontSize: 36)),
                    const SizedBox(height: 8),
                    Text(_tabs[_tab]['label']!,
                      style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600,
                        color: Color(0xFF333355))),
                  ],
                ),
              ),
            ),
          ),
          Container(
            decoration: const BoxDecoration(
              color: Colors.white,
              border: Border(top: BorderSide(color: Color(0xFFEEEEEE))),
            ),
            child: Row(
              children: List.generate(_tabs.length, (i) {
                final isActive = _tab == i;
                return Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => _tab = i),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      margin: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: isActive ? const Color(0xFF00838F).withOpacity(0.12) : Colors.transparent,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        children: [
                          Text(_tabs[i]['emoji']!, style: TextStyle(fontSize: 16,
                            color: isActive ? const Color(0xFF00838F) : Colors.grey)),
                          const SizedBox(height: 2),
                          Text(_tabs[i]['label']!, style: TextStyle(
                            fontSize: 8,
                            color: isActive ? const Color(0xFF00838F) : Colors.grey,
                            fontWeight: isActive ? FontWeight.w700 : FontWeight.normal,
                          )),
                        ],
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// EDIT PERTEMUAN SHEET
// ─────────────────────────────────────────────
class _EditPertemuanSheet extends StatelessWidget {
  final Color color;
  final List<TextEditingController> controllers;
  final VoidCallback onSave;
  const _EditPertemuanSheet({
    required this.color, required this.controllers, required this.onSave,
  });

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.85,
      maxChildSize: 0.95,
      minChildSize: 0.4,
      builder: (ctx, scroll) => Container(
        decoration: const BoxDecoration(
          color: Color(0xFFF8F8FF),
          borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
        ),
        child: Column(
          children: [
            const SizedBox(height: 12),
            Container(width: 36, height: 4,
              decoration: BoxDecoration(color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(2))),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 20, 16, 8),
              child: Row(
                children: [
                  Container(
                    width: 40, height: 40,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [color, color.withOpacity(0.7)],
                        begin: Alignment.topLeft, end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(Icons.edit_rounded, color: Colors.white, size: 18),
                  ),
                  const SizedBox(width: 12),
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Edit Pertemuan', style: TextStyle(
                        fontWeight: FontWeight.w800, fontSize: 18, color: Color(0xFF0D0D2B))),
                      Text('Ubah konten pertemuan ini', style: TextStyle(
                        fontSize: 12, color: Color(0xFFAAAAAA))),
                    ],
                  ),
                  const Spacer(),
                  GestureDetector(
                    onTap: () => Navigator.pop(ctx),
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade100, borderRadius: BorderRadius.circular(10)),
                      child: const Icon(Icons.close_rounded, size: 18, color: Colors.grey),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                controller: scroll,
                padding: EdgeInsets.only(
                  left: 20, right: 20, top: 8,
                  bottom: MediaQuery.of(ctx).viewInsets.bottom + 16,
                ),
                children: [
                  _FancyField(controller: controllers[0], label: 'Judul Pertemuan',
                    icon: Icons.title_rounded, color: color),
                  _FancyField(controller: controllers[1], label: 'Deskripsi',
                    icon: Icons.description_rounded, color: color, maxLines: 4),
                  _FancyField(controller: controllers[2], label: 'Deskripsi Output',
                    icon: Icons.preview_rounded, color: color, maxLines: 3),
                  const SizedBox(height: 8),
                  GestureDetector(
                    onTap: onSave,
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [color, color.withOpacity(0.7)],
                          begin: Alignment.centerLeft, end: Alignment.centerRight,
                        ),
                        borderRadius: BorderRadius.circular(18),
                        boxShadow: [BoxShadow(
                          color: color.withOpacity(0.4),
                          blurRadius: 16, offset: const Offset(0, 6),
                        )],
                      ),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.save_rounded, color: Colors.white, size: 20),
                          SizedBox(width: 10),
                          Text('Simpan Perubahan', style: TextStyle(
                            color: Colors.white, fontWeight: FontWeight.w800, fontSize: 15)),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// HALAMAN PROFIL
// ─────────────────────────────────────────────
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final profile = ChangeNotifierProvider.of<ProfileData>(context);

    return Scaffold(
      backgroundColor: AppTheme.surface,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          _buildProfileAppBar(context, profile),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 120),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildStatsRow(profile),
                  const SizedBox(height: 28),
                  _SectionHeader(title: 'Informasi Mahasiswa',
                    icon: Icons.school_rounded, color: AppTheme.primary),
                  const SizedBox(height: 12),
                  _InfoCard(icon: Icons.badge_rounded,         label: 'Nama Lengkap',  value: profile.nama,        color: AppTheme.primary),
                  _InfoCard(icon: Icons.tag_rounded,           label: 'NIM',           value: profile.nim,         color: AppTheme.accent),
                  _InfoCard(icon: Icons.class_rounded,         label: 'Kelas',         value: profile.kelas,       color: const Color(0xFF00695C)),
                  _InfoCard(icon: Icons.menu_book_rounded,     label: 'Program Studi', value: profile.prodi,       color: const Color(0xFFE65100)),
                  _InfoCard(icon: Icons.location_city_rounded, label: 'Universitas',   value: profile.universitas, color: const Color(0xFF1565C0)),
                  const SizedBox(height: 28),
                  _SectionHeader(title: 'Informasi Mata Kuliah',
                    icon: Icons.laptop_mac_rounded, color: AppTheme.accent),
                  const SizedBox(height: 12),
                  const _InfoCard(icon: Icons.phonelink_rounded,      label: 'Mata Kuliah',    value: 'Mobile Programming',   color: Color(0xFF00838F)),
                  const _InfoCard(icon: Icons.person_pin_rounded,     label: 'Dosen Pengampu', value: 'Nafiah, S.Si., M.Kom', color: Color(0xFFC62828)),
                  const _InfoCard(icon: Icons.calendar_month_rounded, label: 'Semester',       value: 'Genap 2025/2026',      color: Color(0xFF2E7D32)),
                  const SizedBox(height: 28),
                  _buildEditButton(context, profile),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileAppBar(BuildContext context, ProfileData profile) {
    return SliverAppBar(
      expandedHeight: 310,
      pinned: true, floating: false,
      backgroundColor: AppTheme.primary,
      systemOverlayStyle: SystemUiOverlayStyle.light,
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 16),
          child: GestureDetector(
            onTap: () => _openEditDialog(context, profile),
            child: Container(
              padding: const EdgeInsets.all(9),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.15),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.white.withOpacity(0.25)),
              ),
              child: const Icon(Icons.edit_rounded, color: Colors.white, size: 18),
            ),
          ),
        ),
      ],
      flexibleSpace: FlexibleSpaceBar(
        background: Container(
          decoration: const BoxDecoration(gradient: AppTheme.gradient),
          child: Stack(
            children: [
              Positioned(right: -40, top: -40, child: _Circle(size: 240, opacity: 0.06)),
              Positioned(left: -20, bottom: -20, child: _Circle(size: 160, opacity: 0.05)),
              Positioned(right: 30, bottom: 80, child: _Circle(size: 60, opacity: 0.1)),
              Positioned.fill(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const SizedBox(height: 30),
                    _buildAvatar(context, profile),
                    const SizedBox(height: 16),
                    Text(profile.nama, style: const TextStyle(
                      color: Colors.white, fontSize: 24,
                      fontWeight: FontWeight.w800, letterSpacing: -0.3,
                    )),
                    const SizedBox(height: 6),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _Chip(label: profile.kelas, icon: Icons.class_rounded),
                        const SizedBox(width: 8),
                        _Chip(label: profile.nim, icon: Icons.badge_rounded),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAvatar(BuildContext context, ProfileData profile) {
    return GestureDetector(
      onTap: () => _pickPhoto(context, profile),
      child: Stack(
        children: [
          Container(
            width: 114, height: 114,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: [BoxShadow(
                color: AppTheme.accent.withOpacity(0.5),
                blurRadius: 24, spreadRadius: 2,
              )],
            ),
          ),
          Container(
            width: 114, height: 114,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: [Colors.white, AppTheme.gold, Colors.white.withOpacity(0.6)],
                begin: Alignment.topLeft, end: Alignment.bottomRight,
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(3),
              child: ClipOval(
                child: profile.fotoBytes != null
                    ? Image.memory(           // ← Image.memory untuk Web & semua platform
                        profile.fotoBytes!,
                        fit: BoxFit.cover,
                        width: 108,
                        height: 108,
                      )
                    : Container(
                        color: const Color(0xFF283593),
                        child: const Icon(Icons.person_rounded, size: 60, color: Colors.white70),
                      ),
              ),
            ),
          ),
          Positioned(
            bottom: 3, right: 3,
            child: Container(
              width: 34, height: 34,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppTheme.accent, Color(0xFF7C4DFF)],
                  begin: Alignment.topLeft, end: Alignment.bottomRight,
                ),
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 2),
                boxShadow: [BoxShadow(color: AppTheme.accent.withOpacity(0.4), blurRadius: 8)],
              ),
              child: const Icon(Icons.camera_alt_rounded, color: Colors.white, size: 16),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsRow(ProfileData profile) {
    return Transform.translate(
      offset: const Offset(0, -20),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: AppTheme.cardShadow,
        ),
        child: Row(
          children: [
            _StatItem(label: 'Semester',  value: '4', icon: Icons.calendar_today_rounded, color: AppTheme.primary),
            _StatDivider(),
            _StatItem(label: 'UTS', value: 'Ulangan Tengah Semester', icon: Icons.menu_book_rounded, color: AppTheme.accent),
            _StatDivider(),
            _StatItem(label: 'SKS',       value: '2', icon: Icons.star_rounded,           color: AppTheme.gold),
          ],
        ),
      ),
    );
  }

  Widget _buildEditButton(BuildContext context, ProfileData profile) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppTheme.primary, AppTheme.accent],
          begin: Alignment.centerLeft, end: Alignment.centerRight,
        ),
        borderRadius: BorderRadius.circular(18),
        boxShadow: [BoxShadow(color: AppTheme.primary.withOpacity(0.4),
          blurRadius: 16, offset: const Offset(0, 6))],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => _openEditDialog(context, profile),
          borderRadius: BorderRadius.circular(18),
          child: const Padding(
            padding: EdgeInsets.symmetric(vertical: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.edit_rounded, color: Colors.white, size: 20),
                SizedBox(width: 10),
                Text('Edit Profil', style: TextStyle(
                  color: Colors.white, fontWeight: FontWeight.w800, fontSize: 16)),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ── _pickPhoto: gunakan readAsBytes() agar kompatibel di Web ──
  Future<void> _pickPhoto(BuildContext context, ProfileData profile) async {
    final picker = ImagePicker();
    final source = await showModalBottomSheet<ImageSource>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (ctx) => _PhotoSourceSheet(),
    );
    if (source != null) {
      final picked = await picker.pickImage(source: source, imageQuality: 85);
      if (picked != null) {
        final bytes = await picked.readAsBytes(); // ← baca sebagai bytes, bukan File
        profile.update(fotoBytes: bytes);
      }
    }
  }

  void _openEditDialog(BuildContext context, ProfileData profile) {
    final cNama  = TextEditingController(text: profile.nama);
    final cNim   = TextEditingController(text: profile.nim);
    final cKelas = TextEditingController(text: profile.kelas);
    final cProdi = TextEditingController(text: profile.prodi);
    final cUniv  = TextEditingController(text: profile.universitas);

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => _EditProfileSheet(
        controllers: [cNama, cNim, cKelas, cProdi, cUniv],
        onSave: () {
          profile.update(
            nama: cNama.text.trim(), nim: cNim.text.trim(),
            kelas: cKelas.text.trim(), prodi: cProdi.text.trim(),
            universitas: cUniv.text.trim(),
          );
          Navigator.pop(ctx);
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: const Row(children: [
              Icon(Icons.check_circle_rounded, color: Colors.white),
              SizedBox(width: 10),
              Text('Profil berhasil diperbarui!',
                style: TextStyle(fontWeight: FontWeight.w600)),
            ]),
            backgroundColor: AppTheme.primary,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            behavior: SnackBarBehavior.floating,
            margin: const EdgeInsets.all(16),
          ));
        },
      ),
    );
  }
}

// ─────────────────────────────────────────────
// HELPER WIDGETS
// ─────────────────────────────────────────────
class _Circle extends StatelessWidget {
  final double size;
  final double opacity;
  const _Circle({required this.size, required this.opacity});
  @override
  Widget build(BuildContext context) => Container(
    width: size, height: size,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      color: Colors.white.withOpacity(opacity),
    ),
  );
}

class _Chip extends StatelessWidget {
  final String label;
  final IconData icon;
  const _Chip({required this.label, required this.icon});
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
    decoration: BoxDecoration(
      color: Colors.white.withOpacity(0.18),
      borderRadius: BorderRadius.circular(20),
      border: Border.all(color: Colors.white.withOpacity(0.3)),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: Colors.white70, size: 12),
        const SizedBox(width: 5),
        Text(label, style: const TextStyle(
          color: Colors.white, fontSize: 11.5, fontWeight: FontWeight.w600, letterSpacing: 0.3,
        )),
      ],
    ),
  );
}

class _StatItem extends StatelessWidget {
  final String label, value;
  final IconData icon;
  final Color color;
  const _StatItem({required this.label, required this.value,
                   required this.icon, required this.color});
  @override
  Widget build(BuildContext context) => Expanded(
    child: Column(
      children: [
        Container(
          width: 42, height: 42,
          decoration: BoxDecoration(
            color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: color, size: 20),
        ),
        const SizedBox(height: 8),
        Text(value, style: TextStyle(fontWeight: FontWeight.w800, fontSize: 18, color: color)),
        const SizedBox(height: 2),
        Text(label, style: const TextStyle(
          fontSize: 11, color: Color(0xFF9E9E9E), fontWeight: FontWeight.w500)),
      ],
    ),
  );
}

class _StatDivider extends StatelessWidget {
  @override Widget build(BuildContext context) =>
      Container(width: 1, height: 50, color: Colors.grey.shade100);
}

class _SectionHeader extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color color;
  const _SectionHeader({required this.title, required this.icon, required this.color});
  @override
  Widget build(BuildContext context) => Row(
    children: [
      Container(
        width: 36, height: 36,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [color, color.withOpacity(0.7)],
            begin: Alignment.topLeft, end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(10),
          boxShadow: [BoxShadow(color: color.withOpacity(0.3), blurRadius: 8, offset: const Offset(0,3))],
        ),
        child: Icon(icon, color: Colors.white, size: 18),
      ),
      const SizedBox(width: 12),
      Text(title, style: const TextStyle(
        fontWeight: FontWeight.w800, fontSize: 16, color: Color(0xFF0D0D2B), letterSpacing: -0.2,
      )),
    ],
  );
}

class _InfoCard extends StatelessWidget {
  final IconData icon;
  final String label, value;
  final Color color;
  const _InfoCard({required this.icon, required this.label,
                   required this.value, required this.color});
  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.only(bottom: 10),
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(18),
      boxShadow: [
        BoxShadow(color: color.withOpacity(0.07), blurRadius: 14, offset: const Offset(0,4)),
        const BoxShadow(color: Color(0x08000000), blurRadius: 4, offset: Offset(0,1)),
      ],
    ),
    child: Row(
      children: [
        Container(
          width: 46, height: 46,
          decoration: BoxDecoration(
            color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(14),
          ),
          child: Icon(icon, color: color, size: 22),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: const TextStyle(
                color: Color(0xFFAAAAAA), fontSize: 11, fontWeight: FontWeight.w600, letterSpacing: 0.4,
              )),
              const SizedBox(height: 3),
              Text(value, style: const TextStyle(
                color: Color(0xFF0D0D2B), fontWeight: FontWeight.w700, fontSize: 14,
              )),
            ],
          ),
        ),
        Container(
          width: 8, height: 8,
          decoration: BoxDecoration(shape: BoxShape.circle, color: color.withOpacity(0.5)),
        ),
      ],
    ),
  );
}

class _SimFAB extends StatelessWidget {
  final Color color;
  final IconData icon;
  final VoidCallback onTap;
  const _SimFAB({required this.color, required this.icon, required this.onTap});
  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    child: Container(
      width: 48, height: 48,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle,
        boxShadow: [BoxShadow(color: color.withOpacity(0.4), blurRadius: 10, offset: const Offset(0,4))]),
      child: Icon(icon, color: Colors.white, size: 24),
    ),
  );
}

class _PhotoSourceSheet extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.fromLTRB(16, 0, 16, 32),
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(28)),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const SizedBox(height: 12),
        Container(width: 36, height: 4,
          decoration: BoxDecoration(color: Colors.grey.shade200, borderRadius: BorderRadius.circular(2))),
        const SizedBox(height: 20),
        const Text('Pilih Sumber Foto', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 17)),
        const SizedBox(height: 20),
        _SourceTile(
          icon: Icons.camera_alt_rounded, label: 'Ambil dari Kamera',
          sublabel: 'Foto langsung menggunakan kamera',
          color: AppTheme.primary,
          onTap: () => Navigator.pop(context, ImageSource.camera),
        ),
        _SourceTile(
          icon: Icons.photo_library_rounded, label: 'Pilih dari Galeri',
          sublabel: 'Ambil foto dari galeri perangkat',
          color: AppTheme.accent,
          onTap: () => Navigator.pop(context, ImageSource.gallery),
        ),
        const SizedBox(height: 8),
      ],
    ),
  );
}

class _SourceTile extends StatelessWidget {
  final IconData icon;
  final String label, sublabel;
  final Color color;
  final VoidCallback onTap;
  const _SourceTile({required this.icon, required this.label,
    required this.sublabel, required this.color, required this.onTap});
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
    child: Material(
      color: color.withOpacity(0.06),
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              Container(
                width: 50, height: 50,
                decoration: BoxDecoration(
                  color: color.withOpacity(0.15), borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(icon, color: color, size: 24),
              ),
              const SizedBox(width: 14),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
                  const SizedBox(height: 2),
                  Text(sublabel, style: TextStyle(fontSize: 12, color: Colors.grey.shade500)),
                ],
              ),
              const Spacer(),
              Icon(Icons.arrow_forward_ios_rounded, color: color, size: 14),
            ],
          ),
        ),
      ),
    ),
  );
}

class _EditProfileSheet extends StatelessWidget {
  final List<TextEditingController> controllers;
  final VoidCallback onSave;
  const _EditProfileSheet({required this.controllers, required this.onSave});

  static const _fields = [
    ('Nama Lengkap',  Icons.badge_rounded,           Color(0xFF1A237E), TextInputType.text),
    ('NIM',           Icons.tag_rounded,             Color(0xFF6A1B9A), TextInputType.number),
    ('Kelas',         Icons.class_rounded,           Color(0xFF00695C), TextInputType.text),
    ('Program Studi', Icons.menu_book_rounded,       Color(0xFFE65100), TextInputType.text),
    ('Universitas',   Icons.location_city_rounded,   Color(0xFF1565C0), TextInputType.text),
  ];

  @override
  Widget build(BuildContext context) => DraggableScrollableSheet(
    initialChildSize: 0.88,
    maxChildSize: 0.95,
    minChildSize: 0.5,
    builder: (ctx, scroll) => Container(
      decoration: const BoxDecoration(
        color: Color(0xFFF8F8FF),
        borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
      ),
      child: Column(
        children: [
          const SizedBox(height: 12),
          Container(width: 36, height: 4,
            decoration: BoxDecoration(color: Colors.grey.shade300,
              borderRadius: BorderRadius.circular(2))),
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 20, 16, 0),
            child: Row(
              children: [
                Container(
                  width: 40, height: 40,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [AppTheme.primary, AppTheme.accent],
                      begin: Alignment.topLeft, end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.edit_rounded, color: Colors.white, size: 18),
                ),
                const SizedBox(width: 12),
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Edit Profil', style: TextStyle(
                      fontWeight: FontWeight.w800, fontSize: 18, color: Color(0xFF0D0D2B))),
                    Text('Perbarui data mahasiswa', style: TextStyle(
                      fontSize: 12, color: Color(0xFFAAAAAA))),
                  ],
                ),
                const Spacer(),
                GestureDetector(
                  onTap: () => Navigator.pop(ctx),
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade100, borderRadius: BorderRadius.circular(10)),
                    child: const Icon(Icons.close_rounded, size: 18, color: Colors.grey),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 4),
          Expanded(
            child: ListView(
              controller: scroll,
              padding: EdgeInsets.only(
                left: 20, right: 20, top: 16,
                bottom: MediaQuery.of(ctx).viewInsets.bottom + 16,
              ),
              children: [
                ...List.generate(_fields.length, (i) {
                  final (label, icon, color, kbType) = _fields[i];
                  return _FancyField(
                    controller: controllers[i],
                    label: label, icon: icon, color: color,
                    keyboardType: kbType,
                  );
                }),
                const SizedBox(height: 8),
                GestureDetector(
                  onTap: onSave,
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [AppTheme.primary, AppTheme.accent],
                        begin: Alignment.centerLeft, end: Alignment.centerRight,
                      ),
                      borderRadius: BorderRadius.circular(18),
                      boxShadow: [BoxShadow(
                        color: AppTheme.primary.withOpacity(0.4),
                        blurRadius: 16, offset: const Offset(0, 6),
                      )],
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.save_rounded, color: Colors.white, size: 20),
                        SizedBox(width: 10),
                        Text('Simpan Perubahan', style: TextStyle(
                          color: Colors.white, fontWeight: FontWeight.w800, fontSize: 15)),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}

class _FancyField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final IconData icon;
  final Color color;
  final TextInputType keyboardType;
  final int maxLines;
  final bool monospace;

  const _FancyField({
    required this.controller, required this.label,
    required this.icon, required this.color,
    this.keyboardType = TextInputType.text,
    this.maxLines = 1,
    this.monospace = false,
  });

  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.only(bottom: 14),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      boxShadow: [BoxShadow(color: color.withOpacity(0.07), blurRadius: 12, offset: const Offset(0, 4))],
    ),
    child: TextField(
      controller: controller,
      keyboardType: keyboardType,
      maxLines: maxLines,
      style: TextStyle(
        fontFamily: monospace ? 'monospace' : null,
        fontWeight: FontWeight.w700, color: const Color(0xFF0D0D2B), fontSize: 13,
      ),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(color: color.withOpacity(0.8), fontWeight: FontWeight.w600, fontSize: 12),
        prefixIcon: Container(
          margin: const EdgeInsets.all(10),
          width: 36, height: 36,
          decoration: BoxDecoration(
            color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: color, size: 18),
        ),
        filled: true, fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: color.withOpacity(0.15)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: color.withOpacity(0.15)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: color, width: 1.8),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      ),
    ),
  );
}

class _PressableCard extends StatefulWidget {
  final Widget child;
  final VoidCallback onTap;
  const _PressableCard({required this.child, required this.onTap});
  @override State<_PressableCard> createState() => _PressableCardState();
}

class _PressableCardState extends State<_PressableCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this, duration: const Duration(milliseconds: 80),
    lowerBound: 0.96, upperBound: 1.0)..value = 1.0;
  @override void dispose() { _c.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) => GestureDetector(
    onTapDown: (_) => _c.reverse(),
    onTapUp: (_) { _c.forward(); widget.onTap(); },
    onTapCancel: () => _c.forward(),
    child: ScaleTransition(scale: _c, child: widget.child),
  );
}
