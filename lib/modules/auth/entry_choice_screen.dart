import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:locate_your_dentist/common_widgets/color_code.dart';
import 'package:locate_your_dentist/common_widgets/common_textstyles.dart';

class EntryChoiceScreen extends StatelessWidget {
  const EntryChoiceScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final double size = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: AppColors.white,
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              'assets/images/entry_choice_bg.png',
              fit: BoxFit.cover,
              alignment: const Alignment(0, -0.1),
              errorBuilder: (context, error, stackTrace) =>
                  Container(color: AppColors.primary),
            ),
          ),
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withValues(alpha: 0.60),
                    Colors.black.withValues(alpha: 0.38),
                    AppColors.white.withValues(alpha: 0.96),
                    AppColors.white,
                  ],
                  stops: const [0.0, 0.26, 0.46, 0.6],
                ),
              ),
            ),
          ),
          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(height: 10),
                Expanded(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.symmetric(horizontal: size * 0.06),
                    child: Column(
                      children: [
                        SizedBox(height: size * 0.08),
                        Container(
                          width: size * 0.2,
                          height: size * 0.2,
                          padding: EdgeInsets.all(size * 0.012),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColors.white,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.25),
                                blurRadius: 18,
                                offset: const Offset(0, 8),
                              ),
                            ],
                          ),
                          child: ClipOval(
                            child: Image.asset(
                              'assets/images/logolyd.jpg',
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) =>
                                  const Icon(
                                    Icons.local_hospital,
                                    color: AppColors.primary,
                                  ),
                            ),
                          ),
                        ),

                        SizedBox(height: size * 0.04),
                        Text(
                          "Welcome to LYD",
                          textAlign: TextAlign.center,
                          style: AppTextStyles.headline1(
                            context,
                            color: AppColors.white,
                          ),
                        ),
                        SizedBox(height: size * 0.015),
                        Text(
                          "Find the right dental care, near you.",
                          textAlign: TextAlign.center,
                          style: AppTextStyles.body(
                            context,
                            color: AppColors.white,
                          ),
                        ),
                        SizedBox(height: size * 0.09),
                        _entryCard(
                          context,
                          size: size,
                          icon: Icons.groups_outlined,
                          title: "Public Entry",
                          description:
                              "Find nearby clinics,access dental services.",
                          onTap: () => Get.offAllNamed('/patientDashboard'),
                        ),
                        SizedBox(height: size * 0.05),
                        _entryCard(
                          context,
                          size: size,
                          icon: Icons.medical_services_outlined,
                          title: "Dental Professional Entry",
                          description:
                              "Login to manage your profile, clinic and services.",
                          onTap: () => Get.toNamed('/loginTypesPage'),
                        ),
                      ],
                    ),
                  ),
                ),
                Center(
                  child: TextButton(
                    onPressed: () {
                      Get.toNamed('/patientDashboard');
                    },
                    child: Text(
                      "Back To Home",
                      style: AppTextStyles.body(
                        context,
                        color: AppColors.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _entryCard(
    BuildContext context, {
    required double size,
    required IconData icon,
    required String title,
    required String description,
    required VoidCallback onTap,
  }) {
    return Material(
      color: AppColors.white,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.all(size * 0.045),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.primaryLight2),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.04),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                width: size * 0.16,
                height: size * 0.16,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.primaryLight,
                ),
                child: Icon(icon, color: AppColors.primary, size: size * 0.08),
              ),
              SizedBox(width: size * 0.04),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: AppTextStyles.subtitle(
                        context,
                        color: AppColors.black,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      description,
                      style: AppTextStyles.body(context, color: AppColors.grey),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right, color: AppColors.primary),
            ],
          ),
        ),
      ),
    );
  }
}
