import 'dart:ui';
import 'package:flutter/material.dart';
import '../theme.dart';
import '../screens/home_screen.dart';
import '../screens/history_screen.dart';

class CustomLayout extends StatelessWidget {
  final Widget body;
  final bool showBackButton;
  final bool isHistoryMode;

  const CustomLayout({
    super.key,
    required this.body,
    this.showBackButton = false,
    this.isHistoryMode = false,
  });

  @override
  Widget build(BuildContext context) {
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
      body: Stack(
        children: [
          Positioned(
            top: -120,
            right: -80,
            child: Container(
              width: 320,
              height: 320,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    AppColors.violetGlow.withValues(alpha: 0.25),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            bottom: -100,
            left: -80,
            child: Container(
              width: 280,
              height: 280,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    AppColors.violet.withValues(alpha: 0.16),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                if (showBackButton)
                  Padding(
                    padding: const EdgeInsets.only(left: 20, top: 4, bottom: 4),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: ClipOval(
                        child: BackdropFilter(
                          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                          child: InkWell(
                            onTap: () => Navigator.pop(context),
                            child: Container(
                              width: 36,
                              height: 36,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: AppColors.textPrimary
                                    .withValues(alpha: 0.08),
                                border: Border.all(
                                  color:
                                      AppColors.violet.withValues(alpha: 0.4),
                                ),
                              ),
                              child: const Icon(
                                Icons.arrow_back,
                                color: AppColors.textPrimary,
                                size: 18,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                Expanded(child: body),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: _buildBottomNav(context),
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
                      icon: Icon(
                        isHistoryMode ? Icons.menu_book_outlined : Icons.history,
                        color: isHistoryMode
                            ? AppColors.violet
                            : AppColors.textPrimary,
                        size: 26,
                      ),
                      onPressed: () {
                        if (!isHistoryMode) {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const HistoryScreen(),
                            ),
                          );
                        }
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
                              'Pilih komponen PC untuk melihat penjelasan & kerusakan umum, atau mulai cek kerusakan & estimasi harga jual.',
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
              onTap: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const HomeScreen()),
                  (route) => false,
                );
              },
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