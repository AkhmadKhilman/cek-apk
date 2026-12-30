import 'dart:ui';
import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/custom_layout.dart';
import 'output_screen.dart';

class QuestionScreen extends StatefulWidget {
  final bool isWithPrice;

  const QuestionScreen({super.key, required this.isWithPrice});

  @override
  State<QuestionScreen> createState() => _QuestionScreenState();
}

class _QuestionScreenState extends State<QuestionScreen> {
  String selectedKategori = 'RAM';
  final List<String> _options = const [
    'Tidak Yakin',
    'Kurang Yakin',
    'Yakin',
    'Sangat Yakin',
  ];
  final Map<int, String> _answers = {};

  final List<String> _questions = const [
    '1. Apakah komponen sering mengalami restart atau blue screen?',
    '2. Apakah terdapat bau hangus atau panas berlebih saat menyala?',
    '3. Apakah performa menurun drastis dibanding kondisi normal?',
    '4. Apakah komponen terkadang tidak terdeteksi oleh sistem?',
  ];

  @override
  Widget build(BuildContext context) {
    return CustomLayout(
      showBackButton: true,
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 100),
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
                    boxShadow: [BoxShadow(color: AppColors.violet, blurRadius: 10)],
                  ),
                ),
                const SizedBox(width: 8),
                const Text(
                  'Kuesioner Diagnosa',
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
              'Cek Kondisi Part',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w700,
                letterSpacing: -0.6,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Kategori',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 6),
            ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  decoration: BoxDecoration(
                    color: AppColors.textPrimary.withValues(alpha: 0.06),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: AppColors.violet.withValues(alpha: 0.35),
                    ),
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: selectedKategori,
                      dropdownColor: AppColors.surface,
                      isExpanded: true,
                      style: const TextStyle(color: AppColors.textPrimary),
                      iconEnabledColor: AppColors.violet,
                      items: ['RAM', 'SSD', 'HDD', 'VGA', 'PSU', 'Prosesor', 'Motherboard', 'Casing PC']
                          .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                          .toList(),
                      onChanged: (val) => setState(() => selectedKategori = val!),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.textPrimary.withValues(alpha: 0.05),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: AppColors.violet.withValues(alpha: 0.3),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: List.generate(_questions.length, (qIndex) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _questions[qIndex],
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: AppColors.textPrimary,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Wrap(
                              spacing: 6,
                              children: _options.map((opt) {
                                return SizedBox(
                                  width: 135,
                                  height: 32,
                                  child: Row(
                                    children: [
                                      Radio<String>(
                                        value: opt,
                                        groupValue: _answers[qIndex],
                                        activeColor: AppColors.violet,
                                        visualDensity: VisualDensity.compact,
                                        onChanged: (val) => setState(
                                          () => _answers[qIndex] = val!,
                                        ),
                                      ),
                                      Expanded(
                                        child: Text(
                                          opt,
                                          style: const TextStyle(
                                            fontSize: 11,
                                            color: AppColors.textSecondary,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              }).toList(),
                            ),
                          ],
                        ),
                      );
                    }),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 22),
            ClipRRect(
              borderRadius: BorderRadius.circular(999),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
                child: Material(
                  color: AppColors.violet.withValues(alpha: 0.2),
                  child: InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              OutputScreen(showPrice: widget.isWithPrice),
                        ),
                      );
                    },
                    borderRadius: BorderRadius.circular(999),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(999),
                        border: Border.all(
                          color: AppColors.violet.withValues(alpha: 0.6),
                        ),
                      ),
                      child: const Center(
                        child: Text(
                          'Lihat Hasil',
                          style: TextStyle(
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
            ),
          ],
        ),
      ),
    );
  }
}