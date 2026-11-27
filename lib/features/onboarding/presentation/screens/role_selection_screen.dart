import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_button.dart';

// 1. Daftar jenis akun yang tersedia.
enum UserRole { visitor, umkm, organizer }

class RoleSelectionScreen extends StatefulWidget {
  const RoleSelectionScreen({super.key});

  @override
  State<RoleSelectionScreen> createState() => _RoleSelectionScreenState();
}

class _RoleSelectionScreenState extends State<RoleSelectionScreen> {
  // 2. Menyimpan akun yang sedang dipilih.
  UserRole? selectedRole;

  // 3. Fungsi untuk memilih akun.
  void _selectRole(UserRole role) {
    setState(() {
      selectedRole = role;
    });
  }

  // 4. Widget kartu pilihan akun yang reusable.
  Widget _buildRoleOption({
    required UserRole role,
    required String title,
    required String description,
    required IconData icon,
  }) {
    final isSelected = selectedRole == role;

    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: () => _selectRole(role),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeInOut,
            constraints: const BoxConstraints(minHeight: 88),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
            decoration: BoxDecoration(
              color: isSelected
                  ? AppColors.primary.withAlpha(18)
                  : Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: isSelected ? AppColors.primary : AppColors.border,
                width: isSelected ? 1.8 : 1,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withAlpha(12),
                  blurRadius: 8,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Row(
              children: [
                // Circular role icon.
                Container(
                  width: 48,
                  height: 48,
                  decoration: const BoxDecoration(
                    color: AppColors.secondary,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, size: 25, color: Colors.white),
                ),

                const SizedBox(width: 14),

                // Role information.
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textPrimary,
                        ),
                      ),

                      const SizedBox(height: 5),

                      Text(
                        description,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 12,
                          height: 1.35,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(width: 8),

                // Selection indicator.
                Icon(
                  isSelected
                      ? Icons.radio_button_checked
                      : Icons.radio_button_unchecked,
                  color: AppColors.primary,
                  size: 23,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // 5. Fungsi ketika tombol Lanjutkan ditekan.
  void _continueToNextStep() {
    if (selectedRole == null) return;

    final roleName = switch (selectedRole!) {
      UserRole.visitor => 'Event Visitor',
      UserRole.umkm => 'UMKM',
      UserRole.organizer => 'Event Organizer',
    };

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('Anda memilih akun $roleName.'),
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 6. BazaarHub logo.
              Center(
                child: Image.asset(
                  'assets/images/bazzarhub_logo.png',
                  width: 170,
                  height: 50,
                  fit: BoxFit.contain,
                  filterQuality: FilterQuality.high,
                ),
              ),

              const SizedBox(height: 24),

              // 7. Page title.
              const Text(
                'Pilih Akun',
                style: TextStyle(
                  fontSize: 27,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),

              const SizedBox(height: 8),

              // 8. Page description.
              const Text(
                'Pilih bagaimana Anda ingin menggunakan BazaarHub.',
                style: TextStyle(
                  fontSize: 14,
                  height: 1.4,
                  color: AppColors.textSecondary,
                ),
              ),

              const SizedBox(height: 26),

              // 9. Visitor account.
              _buildRoleOption(
                role: UserRole.visitor,
                title: 'Event Visitor',
                description: 'Nikmati event & kuliner lokal.',
                icon: Icons.person_rounded,
              ),

              // 10. UMKM account.
              _buildRoleOption(
                role: UserRole.umkm,
                title: 'UMKM',
                description: 'Jual produk & buka lapak di bazaar.',
                icon: Icons.storefront_rounded,
              ),

              // 11. Event Organizer account.
              _buildRoleOption(
                role: UserRole.organizer,
                title: 'Event Organizer',
                description: 'Kelola event & undang UMKM.',
                icon: Icons.event_note_rounded,
              ),

              const SizedBox(height: 18),

              // 12. Continue button.
              AppButton(
                label: 'Lanjutkan',
                height: 54,
                borderRadius: 10,
                onPressed: selectedRole == null ? null : _continueToNextStep,
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
