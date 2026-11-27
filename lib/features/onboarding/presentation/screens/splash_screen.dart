import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_button.dart';
import 'role_selection_screen.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
          child: Column(
            children: [
              const Spacer(flex: 3),

              Image.asset(
                'assets/images/bazzarhub_logo.png',
                width: (MediaQuery.sizeOf(context).width * 0.82)
                    .clamp(240.0, 300.0)
                    .toDouble(),
                height: 58,
                fit: BoxFit.contain,
                filterQuality: FilterQuality.high,
              ),

              const Spacer(flex: 2),

              const Text(
                'Temukan Event Dukung UMKM\nNikmati Kuliner Lokal',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 19,
                  color: AppColors.textPrimary,
                  height: 1.5,
                ),
              ),

              const Spacer(flex: 2),

              Container(
                width: double.infinity,
                height: 170,
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Icon(
                  Icons.storefront_rounded,
                  size: 85,
                  color: AppColors.primary,
                ),
              ),

              const Spacer(flex: 3),

              SizedBox(
                width: double.infinity,
                height: 80,
                child: AppButton(
                  label: 'Mulai',
                  height: 80,
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => const RoleSelectionScreen(),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
