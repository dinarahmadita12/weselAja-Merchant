import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../../core/app_export.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int currentIndex = 0;

  final List<Map<String, String>> onboardingData = [
    {
      'title': 'Notifikasi Suara Otomatis Saat Pembayaran Masuk',
      'description':
          'Terima notifikasi suara real-time berisi nominal dan pengirim setiap ada transaksi.',
    },
    {
      'title': 'Keamanan Cerdas dengan Deteksi Anomali AI',
      'description':
          'Lindungi bisnismu dari transaksi mencurigakan dengan pemantauan otomatis dari sistem cerdas.',
    },
    {
      'title': 'Pantau Transaksi & Deteksi Penurunan Penjualan Otomatis',
      'description':
          'Pantau arus keuangan harian dan deteksi otomatis saat terjadi penurunan penjualan.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        systemNavigationBarColor: Colors.white,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: AppTheme.backgroundWhite,
        body: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: onboardingData.length,
                  onPageChanged: (index) {
                    setState(() {
                      currentIndex = index;
                    });
                  },
                  itemBuilder: (context, index) {
                    return _buildPage(
                      title: onboardingData[index]['title']!,
                      description: onboardingData[index]['description']!,
                      index: index,
                    );
                  },
                ),
              ),
              _buildIndicator(),
              SizedBox(height: 2.h),
              _buildButton(),
              SizedBox(height: 4.h),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPage(
      {required String title,
      required String description,
      required int index}) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 6.w),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // 🖼 Ganti dengan ilustrasi sesuai index
          _buildIllustration(index),
          SizedBox(height: 6.h),
          Text(
            title,
            textAlign: TextAlign.center,
            style: AppTheme.lightTheme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w700,
              color: AppTheme.textPrimary,
            ),
          ),
          SizedBox(height: 3.h),
          Text(
            description,
            textAlign: TextAlign.center,
            style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
              color: AppTheme.textSecondary,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIllustration(int index) {
    // Tentukan path gambar sesuai index
    String assetName;
    switch (index) {
      case 0:
        assetName = 'assets/images/onboarding1.png';
        break;
      case 1:
        assetName = 'assets/images/onboarding2.png';
        break;
      case 2:
        assetName = 'assets/images/onboarding3.png';
        break;
      default:
        assetName = 'assets/images/onboarding1.png';
    }

    return Container(
      width: 80.w,
      height: 35.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12.0),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12.0),
        child: Image.asset(
          assetName,
          fit: BoxFit.cover, // atau BoxFit.contain sesuai desain
        ),
      ),
    );
  }

  Widget _buildIndicator() {
    return SmoothPageIndicator(
      controller: _pageController,
      count: onboardingData.length,
      effect: WormEffect(
        dotHeight: 1.0.h,
        dotWidth: 2.5.w,
        activeDotColor: AppTheme.primaryOrange,
        dotColor: AppTheme.borderGray,
      ),
    );
  }

  Widget _buildButton() {
    return SizedBox(
      width: 90.w,
      height: 6.h,
      child: ElevatedButton(
        onPressed: () {
          if (currentIndex == onboardingData.length - 1) {
            Navigator.pushReplacementNamed(context, AppRoutes.loginScreen);
          } else {
            _pageController.nextPage(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeIn,
            );
          }
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: AppTheme.secondaryGold,
          foregroundColor: AppTheme.textPrimary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(50),
          ),
        ),
        child: Text(
          currentIndex == onboardingData.length - 1 ? 'Mulai' : 'Lanjut',
          style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
