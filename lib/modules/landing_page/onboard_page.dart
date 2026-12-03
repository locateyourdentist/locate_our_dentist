import 'dart:async';
import 'package:flutter/material.dart';
import 'package:locate_your_dentist/common_widgets/color_code.dart';
import 'package:locate_your_dentist/common_widgets/common_textstyles.dart';
import 'package:locate_your_dentist/modules/landing_page/onboard_illustrations.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class OnBoardPage extends StatefulWidget {
  const OnBoardPage({super.key});

  @override
  State<OnBoardPage> createState() => _OnBoardPageState();
}

class _OnBoardPageState extends State<OnBoardPage> {
  int selectIndex = 0;
  late PageController _pageController;
  Timer? _timer;

  final List<Map<String, dynamic>> onBoardPages = [
    {
      "title": "Find Nearby Clinics",
      "description":
          "Discover trusted dental clinics near you and book the right care in seconds.",
      "image": "assets/images/onboard_clinic.png",
    },
    {
      "title": "Buy & Sell Instruments",
      "description":
          "A marketplace built for dental professionals — buy equipment you need, sell what you don't.",
      "illustrationBuilder": (Size size) =>
          InstrumentsIllustration(size: size),
    },
    {
      "title": "Webinars & Training",
      "description":
          "Join expert-led webinars and training sessions from top organizations, anytime.",
      "illustrationBuilder": (Size size) => WebinarIllustration(size: size),
    },
    {
      "title": "Find Dental Jobs",
      "description":
          "Explore the latest job openings posted by clinics, labs and shops looking for talent.",
      "illustrationBuilder": (Size size) => JobsIllustration(size: size),
    },
  ];

  void _finishOnboarding() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isShowOnboard', true);
  }

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: 0);
    _timer = Timer.periodic(const Duration(seconds: 4), (Timer timer) {
      if (!mounted) return;
      if (selectIndex < onBoardPages.length - 1) {
        selectIndex++;
      } else {
        selectIndex = 0;
      }
      _pageController.animateToPage(
        selectIndex,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final bool isLastPage = selectIndex == onBoardPages.length - 1;

    return Scaffold(
      backgroundColor: AppColors.white,
      body: Stack(
        children: [
          // Full-bleed illustration carousel.
          PageView.builder(
            controller: _pageController,
            onPageChanged: (int index) {
              setState(() => selectIndex = index);
            },
            itemCount: onBoardPages.length,
            itemBuilder: (context, index) {
              final page = onBoardPages[index];
              final illustrationBuilder =
                  page['illustrationBuilder'] as Widget Function(Size)?;
              if (illustrationBuilder != null) {
                return SizedBox(
                  height: size.height,
                  width: size.width,
                  child: illustrationBuilder(size),
                );
              }
              return Image.asset(
                page['image'],
                height: size.height,
                width: size.width,
                fit: BoxFit.cover,
                alignment: Alignment.topCenter,
                errorBuilder: (context, error, stackTrace) =>
                    Container(color: AppColors.primaryLight),
              );
            },
          ),

          // Gradient scrim so the floating card below always reads clearly,
          // regardless of how light or busy a given illustration is.
          Positioned.fill(
            child: IgnorePointer(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      AppColors.white.withValues(alpha: 0.0),
                      AppColors.white.withValues(alpha: 0.55),
                      AppColors.white,
                    ],
                    stops: const [0.0, 0.42, 0.58, 0.66],
                  ),
                ),
              ),
            ),
          ),

          // Top bar: brand mark + quick skip.
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: AppColors.white.withValues(alpha: 0.85),
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.08),
                              blurRadius: 8,
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.medical_services_rounded,
                          color: AppColors.primary,
                          size: 18,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        "LYD",
                        style: AppTextStyles.body(
                          context,
                          color: AppColors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  if (!isLastPage)
                    TextButton(
                      onPressed: () {
                        _pageController.animateToPage(
                          onBoardPages.length - 1,
                          duration: const Duration(milliseconds: 500),
                          curve: Curves.easeInOut,
                        );
                      },
                      child: Text(
                        "Skip",
                        style: AppTextStyles.caption(
                          context,
                          color: AppColors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),

          // Floating bottom sheet: title, description, indicator, actions.
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.fromLTRB(
                24,
                28,
                24,
                MediaQuery.of(context).padding.bottom + 24,
              ),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(32),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.08),
                    blurRadius: 24,
                    offset: const Offset(0, -8),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 300),
                    child: Column(
                      key: ValueKey<int>(selectIndex),
                      children: [
                        Text(
                          onBoardPages[selectIndex]['title'],
                          textAlign: TextAlign.center,
                          style: AppTextStyles.headline1(
                            context,
                            color: AppColors.black,
                          ).copyWith(fontWeight: FontWeight.w800),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          onBoardPages[selectIndex]['description'],
                          textAlign: TextAlign.center,
                          style: AppTextStyles.body(
                            context,
                            color: AppColors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Worm-style page indicator.
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(onBoardPages.length, (index) {
                      bool isActive = index == selectIndex;
                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeOut,
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        height: 8,
                        width: isActive ? 26 : 8,
                        decoration: BoxDecoration(
                          gradient: isActive
                              ? const LinearGradient(
                                  colors: [
                                    AppColors.primary,
                                    AppColors.secondary,
                                  ],
                                )
                              : null,
                          color: isActive ? null : Colors.grey.shade300,
                          borderRadius: BorderRadius.circular(10),
                        ),
                      );
                    }),
                  ),
                  const SizedBox(height: 26),

                  // Primary action: advance through the carousel, then hand
                  // off to the existing patient/professional entry points.
                  SizedBox(
                    width: double.infinity,
                    height: 54,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [AppColors.primary, AppColors.secondary],
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight,
                        ),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.transparent,
                          shadowColor: Colors.transparent,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        onPressed: () {
                          if (isLastPage) {
                            _finishOnboarding();
                            Get.offAllNamed('/welcomeEntryPage');
                          } else {
                            _pageController.nextPage(
                              duration: const Duration(milliseconds: 500),
                              curve: Curves.easeInOut,
                            );
                          }
                        },
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              isLastPage ? "Get Started" : "Next",
                              style: AppTextStyles.body(
                                context,
                                color: AppColors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(width: 6),
                            const Icon(
                              Icons.arrow_forward_rounded,
                              color: AppColors.white,
                              size: 18,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),

                  TextButton(
                    onPressed: () {
                      _finishOnboarding();
                      Get.toNamed('/loginPage');
                    },
                    child: Text.rich(
                      TextSpan(
                        text: "Already have an account? ",
                        style: AppTextStyles.caption(
                          context,
                          color: AppColors.grey,
                        ),
                        children: [
                          TextSpan(
                            text: "Login",
                            style: AppTextStyles.caption(
                              context,
                              color: AppColors.primary,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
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
}
