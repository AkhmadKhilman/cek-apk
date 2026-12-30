import 'dart:math';
import 'dart:ui';
import 'package:flutter/material.dart';
import '../theme.dart';
import 'input_part_screen.dart';
import 'history_screen.dart';

class PartItem {
  final String name;
  final IconData icon;
  final String description;
  final List<String> commonIssues;

  const PartItem({
    required this.name,
    required this.icon,
    required this.description,
    required this.commonIssues,
  });
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  final PageController _pageController = PageController();
  int _currentPage = 0;
  Offset? _touchPos;

  final List<List<PartItem>> _pages = const [
    [
      PartItem(
        name: 'RAM',
        icon: Icons.memory,
        description:
            'Memori sementara yang menyimpan data aplikasi dan sistem operasi yang sedang berjalan agar aksesnya cepat.',
        commonIssues: [
          'Komputer sering Blue Screen (BSOD) atau restart sendiri',
          'PC menyala tapi layar tidak tampil (no display)',
          'Kapasitas RAM tidak terbaca penuh di sistem',
          'Pin konektor kotor atau beroksidasi',
        ],
      ),
      PartItem(
        name: 'SSD',
        icon: Icons.storage,
        description:
            'Media penyimpanan berbasis flash memory yang jauh lebih cepat dari HDD untuk booting OS dan membuka aplikasi.',
        commonIssues: [
          'Kesehatan (Health) menurun drastis atau cepat habis',
          'SSD tidak terdeteksi di BIOS maupun Windows',
          'Kecepatan baca/tulis drop secara tiba-tiba',
          'Bad block atau error saat menyimpan file',
        ],
      ),
      PartItem(
        name: 'HDD',
        icon: Icons.save,
        description:
            'Media penyimpanan berbasis piringan magnetik dengan kapasitas besar dan harga terjangkau untuk arsip data.',
        commonIssues: [
          'Muncul bunyi klik atau berdecit dari piringan',
          'Banyak bad sector sehingga file rusak/corrupt',
          'Loading dan transfer data sangat lambat',
          'Harddisk tidak terbaca di sistem',
        ],
      ),
      PartItem(
        name: 'VGA',
        icon: Icons.developer_board,
        description:
            'Kartu grafis (GPU) yang memproses rendering gambar, video, desain 3D, dan game ke monitor.',
        commonIssues: [
          'Muncul artefak (garis/kotak aneh) di layar',
          'Suhu overheat dan kipas berputar kencang/mati',
          'Driver crash atau layar hitam saat main game',
          'Port HDMI / DisplayPort tidak mengeluarkan sinyal',
        ],
      ),
    ],
    [
      PartItem(
        name: 'PSU',
        icon: Icons.power,
        description:
            'Power Supply Unit yang menyalurkan dan menstabilkan daya listrik ke seluruh komponen PC.',
        commonIssues: [
          'PC mati total atau gagal menyala sama sekali',
          'Komputer mati mendadak saat beban berat',
          'Bau hangus, percikan api, atau kapasitor kembung',
          'Tegangan output tidak stabil (drop)',
        ],
      ),
      PartItem(
        name: 'Prosesor',
        icon: Icons.select_all,
        description:
            'Otak utama komputer (CPU) yang menjalankan seluruh instruksi dan perhitungan sistem.',
        commonIssues: [
          'Suhu cepat naik hingga thermal throttling',
          'Pin bengkok atau patah (pada tipe PGA/LGA tertentu)',
          'Sistem freeze atau crash saat pemrosesan berat',
          'Tidak terdeteksi karena masalah soket motherboard',
        ],
      ),
      PartItem(
        name: 'Motherboard',
        icon: Icons.developer_mode,
        description:
            'Papan sirkuit utama yang menghubungkan prosesor, RAM, VGA, penyimpanan, dan semua perangkat PC.',
        commonIssues: [
          'Slot RAM, PCIe, atau port USB/LAN mati',
          'Kapasitor kembung atau jalur PCB korosi/putus',
          'Error BIOS atau gagal POST saat dinyalakan',
          'Chipset overheat atau short circuit (korslet)',
        ],
      ),
      PartItem(
        name: 'Casing PC',
        icon: Icons.computer,
        description:
            'Rangka pelindung komponen PC sekaligus pengatur aliran udara (airflow) agar suhu tetap terjaga.',
        commonIssues: [
          'Tombol power/reset atau port front panel rusak',
          'Airflow buruk sehingga komponen cepat panas',
          'Rangka penyok, kaca tempered retak, atau berkarat',
          'Kipas casing berisik atau berhenti berputar',
        ],
      ),
    ],
  ];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    _pageController.dispose();
    super.dispose();
  }

  void _showPartDetail(PartItem item) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) {
        return ClipRRect(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
            child: Container(
              padding: const EdgeInsets.fromLTRB(24, 14, 24, 28),
              decoration: BoxDecoration(
                color: AppColors.surface.withValues(alpha: 0.92),
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(24)),
                border: Border(
                  top: BorderSide(
                    color: AppColors.violet.withValues(alpha: 0.45),
                  ),
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: AppColors.textPrimary.withValues(alpha: 0.25),
                        borderRadius: BorderRadius.circular(999),
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),
                  Row(
                    children: [
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: AppColors.violet.withValues(alpha: 0.16),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: AppColors.violet.withValues(alpha: 0.45),
                          ),
                        ),
                        child: Icon(
                          item.icon,
                          color: AppColors.violet,
                          size: 24,
                        ),
                      ),
                      const SizedBox(width: 14),
                      Text(
                        item.name,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Penjelasan',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppColors.violet,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    item.description,
                    style: TextStyle(
                      fontSize: 13.5,
                      height: 1.45,
                      color: AppColors.textPrimary.withValues(alpha: 0.8),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Kerusakan yang Sering Terjadi',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppColors.violet,
                    ),
                  ),
                  const SizedBox(height: 8),
                  ...item.commonIssues.map(
                    (issue) => Padding(
                      padding: const EdgeInsets.only(bottom: 6),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Padding(
                            padding: EdgeInsets.only(top: 6),
                            child: Icon(
                              Icons.circle,
                              size: 6,
                              color: AppColors.violet,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              issue,
                              style: TextStyle(
                                fontSize: 13,
                                height: 1.4,
                                color: AppColors.textPrimary
                                    .withValues(alpha: 0.78),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),
                  _GlassPillButton(
                    text: 'Tutup',
                    isPrimary: true,
                    onTap: () => Navigator.pop(context),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final ballCenter = Offset(size.width / 2, size.height * 0.42);
    final ballRadius = min(size.width * 0.42, size.height * 0.24);

    return Scaffold(
      backgroundColor: AppColors.background,
      extendBody: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: false,
        title: const Text(
          'CEKPART',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w600,
            fontSize: 16,
            letterSpacing: 3,
          ),
        ),
      ),
      body: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onPanStart: (d) => setState(() => _touchPos = d.localPosition),
        onPanUpdate: (d) => setState(() => _touchPos = d.localPosition),
        onPanEnd: (_) => setState(() => _touchPos = null),
        onTapDown: (d) => setState(() => _touchPos = d.localPosition),
        onTapUp: (_) => setState(() => _touchPos = null),
        child: Stack(
          children: [
            Positioned(
              left: 0,
              right: 0,
              top: ballCenter.dy - (size.width * 0.13),
              child: Center(
                child: Text(
                  'CEKPART',
                  style: TextStyle(
                    fontSize: size.width * 0.21,
                    fontWeight: FontWeight.w900,
                    letterSpacing: -3,
                    color: const Color(0xFF1A1229),
                  ),
                ),
              ),
            ),
            Positioned.fill(
              child: AnimatedBuilder(
                animation: _controller,
                builder: (context, _) {
                  return CustomPaint(
                    painter: PlasmaGlobePainter(
                      time: _controller.value * 2 * pi,
                      center: ballCenter,
                      radius: ballRadius,
                      touchPos: _touchPos,
                    ),
                  );
                },
              ),
            ),
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 88),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 7,
                          height: 7,
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColors.violet,
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.violet,
                                blurRadius: 10,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Text(
                          'Sistem Pakar Hardware PC',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Selamat datang di\nCekPart',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                        height: 1.1,
                        letterSpacing: -0.8,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Ketuk komponen untuk info kerusakan, atau mulai cek & estimasi harga di bawah.',
                      style: TextStyle(
                        fontSize: 12,
                        height: 1.35,
                        color: AppColors.textPrimary.withValues(alpha: 0.65),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Expanded(
                      child: Row(
                        children: [
                          _GlassCircleButton(
                            icon: Icons.chevron_left,
                            size: 32,
                            onTap: () {
                              if (_currentPage > 0) {
                                _pageController.previousPage(
                                  duration: const Duration(milliseconds: 300),
                                  curve: Curves.easeInOut,
                                );
                              }
                            },
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: PageView.builder(
                              controller: _pageController,
                              itemCount: _pages.length,
                              onPageChanged: (index) {
                                setState(() => _currentPage = index);
                              },
                              itemBuilder: (context, pageIndex) {
                                final items = _pages[pageIndex];
                                return Column(
                                  children: [
                                    Expanded(
                                      child: Row(
                                        children: [
                                          Expanded(
                                              child: _buildPartCard(items[0])),
                                          const SizedBox(width: 10),
                                          Expanded(
                                              child: _buildPartCard(items[1])),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(height: 10),
                                    Expanded(
                                      child: Row(
                                        children: [
                                          Expanded(
                                              child: _buildPartCard(items[2])),
                                          const SizedBox(width: 10),
                                          Expanded(
                                              child: _buildPartCard(items[3])),
                                        ],
                                      ),
                                    ),
                                  ],
                                );
                              },
                            ),
                          ),
                          const SizedBox(width: 8),
                          _GlassCircleButton(
                            icon: Icons.chevron_right,
                            size: 32,
                            onTap: () {
                              if (_currentPage < _pages.length - 1) {
                                _pageController.nextPage(
                                  duration: const Duration(milliseconds: 300),
                                  curve: Curves.easeInOut,
                                );
                              }
                            },
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    _GlassPillButton(
                      text: 'Cek Kerusakan & Harga Jual',
                      isPrimary: true,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const InputPartScreen(),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNav(context),
    );
  }

  Widget _buildPartCard(PartItem item) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Material(
          color: AppColors.textPrimary.withValues(alpha: 0.06),
          child: InkWell(
            onTap: () => _showPartDetail(item),
            borderRadius: BorderRadius.circular(16),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: AppColors.violet.withValues(alpha: 0.3),
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    item.icon,
                    size: 32,
                    color: AppColors.violet,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    item.name,
                    textAlign: TextAlign.center,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBottomNav(BuildContext context) {
    return SizedBox(
      height: 76,
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          ClipRect(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
              child: Container(
                height: 56,
                decoration: BoxDecoration(
                  color: AppColors.background.withValues(alpha: 0.72),
                  border: Border(
                    top: BorderSide(
                      color: AppColors.violet.withValues(alpha: 0.25),
                    ),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    IconButton(
                      icon: const Icon(
                        Icons.history,
                        color: AppColors.textPrimary,
                        size: 26,
                      ),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const HistoryScreen(),
                          ),
                        );
                      },
                    ),
                    const SizedBox(width: 48),
                    IconButton(
                      icon: const Icon(
                        Icons.help_outline,
                        color: AppColors.textPrimary,
                        size: 26,
                      ),
                      onPressed: () {
                        showDialog(
                          context: context,
                          builder: (_) => AlertDialog(
                            backgroundColor: AppColors.surface,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                              side: BorderSide(
                                color: AppColors.violet.withValues(alpha: 0.4),
                              ),
                            ),
                            title: const Text(
                              'Bantuan',
                              style: TextStyle(color: AppColors.textPrimary),
                            ),
                            content: const Text(
                              'Ketuk salah satu komponen untuk melihat penjelasan & kerusakan umum. Tekan tombol utama untuk memulai diagnosa & estimasi harga jual.',
                              style: TextStyle(color: AppColors.textSecondary),
                            ),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(context),
                                child: const Text(
                                  'Tutup',
                                  style: TextStyle(color: AppColors.violet),
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 14,
            child: GestureDetector(
              onTap: () {},
              child: Container(
                width: 54,
                height: 54,
                decoration: BoxDecoration(
                  color: AppColors.violet,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.background, width: 3),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.violet.withValues(alpha: 0.55),
                      blurRadius: 16,
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.home_outlined,
                  color: AppColors.background,
                  size: 28,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _GlassPillButton extends StatelessWidget {
  final String text;
  final VoidCallback onTap;
  final bool isPrimary;

  const _GlassPillButton({
    required this.text,
    required this.onTap,
    this.isPrimary = false,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(999),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
        child: Material(
          color: isPrimary
              ? AppColors.violet.withValues(alpha: 0.2)
              : AppColors.textPrimary.withValues(alpha: 0.08),
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(999),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 15),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(999),
                border: Border.all(
                  color: isPrimary
                      ? AppColors.violet.withValues(alpha: 0.6)
                      : AppColors.textPrimary.withValues(alpha: 0.25),
                ),
              ),
              child: Center(
                child: Text(
                  text,
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _GlassCircleButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final double size;

  const _GlassCircleButton({
    required this.icon,
    required this.onTap,
    this.size = 36,
  });

  @override
  Widget build(BuildContext context) {
    return ClipOval(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: InkWell(
          onTap: onTap,
          child: Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.textPrimary.withValues(alpha: 0.08),
              border: Border.all(
                color: AppColors.violet.withValues(alpha: 0.4),
              ),
            ),
            child: Icon(icon, size: size * 0.55, color: AppColors.textPrimary),
          ),
        ),
      ),
    );
  }
}

class PlasmaGlobePainter extends CustomPainter {
  final double time;
  final Offset center;
  final double radius;
  final Offset? touchPos;

  PlasmaGlobePainter({
    required this.time,
    required this.center,
    required this.radius,
    this.touchPos,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final roomGlow = Paint()
      ..shader = RadialGradient(
        colors: [
          AppColors.violetGlow.withValues(alpha: 0.3),
          const Color(0xFF3A0CA3).withValues(alpha: 0.12),
          Colors.transparent,
        ],
      ).createShader(Rect.fromCircle(center: center, radius: radius * 2.2));
    canvas.drawCircle(center, radius * 2.2, roomGlow);

    final glassFill = Paint()
      ..shader = RadialGradient(
        colors: [
          const Color(0xFF2B124C).withValues(alpha: 0.55),
          const Color(0xFF0E081A).withValues(alpha: 0.8),
          const Color(0xFF4A2580).withValues(alpha: 0.4),
        ],
        stops: const [0.0, 0.72, 1.0],
      ).createShader(Rect.fromCircle(center: center, radius: radius));
    canvas.drawCircle(center, radius, glassFill);

    canvas.save();
    canvas.clipPath(
        Path()..addOval(Rect.fromCircle(center: center, radius: radius)));

    const filamentCount = 14;
    for (int i = 0; i < filamentCount; i++) {
      final baseAngle = (i / filamentCount) * 2 * pi;
      final wander = 0.25 * sin(time * (1.2 + (i % 3) * 0.4) + i * 1.7);
      double angle = baseAngle + wander;

      if (touchPos != null) {
        final touchVec = touchPos! - center;
        final touchAngle = atan2(touchVec.dy, touchVec.dx);
        final diff = atan2(sin(touchAngle - angle), cos(touchAngle - angle));
        angle += diff * 0.45;
      }

      final end = Offset(
        center.dx + cos(angle) * radius * 0.96,
        center.dy + sin(angle) * radius * 0.96,
      );

      _drawBolt(canvas, center, end, i * 1.37 + time * 2.0, 1.2);
    }

    if (touchPos != null) {
      final vec = touchPos! - center;
      final dist = vec.distance;
      final clampedEnd =
          dist > radius ? center + (vec / dist) * (radius * 0.98) : touchPos!;
      _drawBolt(canvas, center, clampedEnd, time * 12.0, 2.8, isBright: true);
    }

    final electrodeGlow = Paint()
      ..shader = const RadialGradient(
        colors: [
          Color(0xFFFFE6FF),
          Color(0xFFC45BFF),
          Colors.transparent,
        ],
      ).createShader(Rect.fromCircle(center: center, radius: radius * 0.22));
    canvas.drawCircle(center, radius * 0.22, electrodeGlow);

    canvas.restore();

    final rimPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4
      ..color = AppColors.violet.withValues(alpha: 0.45);
    canvas.drawCircle(center, radius, rimPaint);
  }

  void _drawBolt(
    Canvas canvas,
    Offset start,
    Offset end,
    double seed,
    double width, {
    bool isBright = false,
  }) {
    final path = Path()..moveTo(start.dx, start.dy);
    final dir = end - start;
    final len = dir.distance;
    if (len < 1) return;
    final normal = Offset(-dir.dy / len, dir.dx / len);

    const segments = 10;
    for (int s = 1; s < segments; s++) {
      final t = s / segments;
      final base = Offset.lerp(start, end, t)!;
      final envelope = sin(t * pi);
      final jitter = sin(seed * 3.1 + s * 4.7) * 14.0 * envelope;
      path.lineTo(base.dx + normal.dx * jitter, base.dy + normal.dy * jitter);
    }
    path.lineTo(end.dx, end.dy);

    final glowPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = width * 4.5
      ..color = (isBright ? const Color(0xFFFF45A3) : const Color(0xFF9D4EDD))
          .withValues(alpha: isBright ? 0.5 : 0.25)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6);
    canvas.drawPath(path, glowPaint);

    final corePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = width
      ..color = isBright ? const Color(0xFFFFFFFF) : const Color(0xFFE0B3FF);
    canvas.drawPath(path, corePaint);
  }

  @override
  bool shouldRepaint(covariant PlasmaGlobePainter oldDelegate) => true;
}