import 'dart:ui';
import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/custom_layout.dart';
import 'question_screen.dart';

class InputPartScreen extends StatefulWidget {
  const InputPartScreen({super.key});

  @override
  State<InputPartScreen> createState() => _InputPartScreenState();
}

class _InputPartScreenState extends State<InputPartScreen> {
  String? selectedKategori = 'RAM';
  String? selectedMerek = 'Corsair';
  String? selectedSeri = 'Vengeance LPX';
  String? selectedTahun = '2022';
  String? selectedBulan = 'Januari';

  @override
  Widget build(BuildContext context) {
    return CustomLayout(
      showBackButton: true,
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 100),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildEyebrow('Data Komponen'),
            const SizedBox(height: 6),
            const Text(
              'Input Detail Part',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w700,
                letterSpacing: -0.6,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 16),
            _buildLabel('Kategori'),
            _buildDropdown(
              ['RAM', 'SSD', 'HDD', 'VGA', 'PSU', 'Prosesor', 'Motherboard', 'Casing PC'],
              selectedKategori,
              (val) => setState(() => selectedKategori = val),
            ),
            _buildLabel('Merek'),
            _buildDropdown(
              ['Corsair', 'Kingston', 'ASUS', 'Gigabyte', 'Lainnya'],
              selectedMerek,
              (val) => setState(() => selectedMerek = val),
            ),
            _buildLabel('Merek Lainnya'),
            _buildTextField('Isi jika memilih Lainnya'),
            _buildLabel('Seri Komponen'),
            _buildDropdown(
              ['Vengeance LPX', 'ROG Strix', 'EVO 970', 'Lainnya'],
              selectedSeri,
              (val) => setState(() => selectedSeri = val),
            ),
            _buildLabel('Seri Lainnya'),
            _buildTextField('Isi jika memilih Lainnya'),
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildLabel('Tahun'),
                      _buildDropdown(
                        ['2020', '2021', '2022', '2023', '2024', '2025', '2026'],
                        selectedTahun,
                        (val) => setState(() => selectedTahun = val),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildLabel('Bulan'),
                      _buildDropdown(
                        ['Januari', 'Februari', 'Maret', 'April', 'Mei', 'Juni'],
                        selectedBulan,
                        (val) => setState(() => selectedBulan = val),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 26),
            _buildPrimaryButton('Lanjut', () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const QuestionScreen(isWithPrice: true),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildEyebrow(String text) {
    return Row(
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
        Text(
          text,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }

  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(top: 12, bottom: 6),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: AppColors.textSecondary,
        ),
      ),
    );
  }

  Widget _buildDropdown(
    List<String> items,
    String? value,
    ValueChanged<String?> onChanged,
  ) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(14),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(
            color: AppColors.textPrimary.withValues(alpha: 0.06),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppColors.violet.withValues(alpha: 0.3)),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: value,
              dropdownColor: AppColors.surface,
              isExpanded: true,
              style: const TextStyle(color: AppColors.textPrimary, fontSize: 14),
              iconEnabledColor: AppColors.violet,
              items: items
                  .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                  .toList(),
              onChanged: onChanged,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(String hint) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(14),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.textPrimary.withValues(alpha: 0.06),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppColors.violet.withValues(alpha: 0.3)),
          ),
          child: TextField(
            style: const TextStyle(color: AppColors.textPrimary, fontSize: 14),
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: TextStyle(
                color: AppColors.textPrimary.withValues(alpha: 0.4),
                fontSize: 13,
              ),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 14,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPrimaryButton(String text, VoidCallback onTap) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(999),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
        child: Material(
          color: AppColors.violet.withValues(alpha: 0.2),
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(999),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 15),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(999),
                border: Border.all(color: AppColors.violet.withValues(alpha: 0.6)),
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