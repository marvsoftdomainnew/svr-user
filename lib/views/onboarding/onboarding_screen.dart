import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:svr/Constants/app_keys.dart';
import 'package:svr/views/onboarding/onboard_custome_button.dart';
import '../../Constants/app_colors.dart';
import '../../roots/app_routes.dart';
import '../../services/sharedpreferences_service.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  _OnboardingScreenState createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;
  late SharedPreferencesService prefsService;

  @override
  void initState() {
    super.initState();
    prefsService = Provider.of<SharedPreferencesService>(
      context,
      listen: false,
    );
  }

  final List<Map<String, String>> _pages = [
  {
    "image": "lib/assets/images/On-Board img 1.png",
    "title": "Pure Water, Pure Health",
    "desc": "Experience advanced RO & filtration systems ensuring clean, safe drinking water for your family.",
  },
  {
    "image": "lib/assets/images/On-Board img 3.png",
    "title": "Smart Filtration Solutions",
    "desc": "From carbon filters to sand & iron filters — we’ve got every solution to tackle water impurities.",
  },
  {
    "image": "lib/assets/images/On-Board img 1.png",
    "title": "24/7 Support & Quick Delivery",
    "desc": "Shop with confidence – we offer next-day delivery, round-the-clock help & authentic quality assurance.",
  },
];


  Future<void> _navigateToDashboard() async {
    await prefsService.setBool(AppKeys.onboardingComplete, true);
    Navigator.pushNamedAndRemoveUntil(
      context,
      AppRoutes.login,
      (route) => false,
    );
  }

  void _nextPage() {
    if (_currentIndex < _pages.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.ease,
      );
    } else {
      _navigateToDashboard();
    }
  }

  void _skip() => _navigateToDashboard();

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    final statusBarHeight = MediaQuery.of(context).padding.top;

    return Scaffold(
      backgroundColor: Colors.white,
      extendBodyBehindAppBar: true,
      body: Column(
        children: [
          Expanded(
            child: Stack(
              children: [
                PageView.builder(
                  controller: _pageController,
                  itemCount: _pages.length,
                  onPageChanged: (index) {
                    setState(() {
                      _currentIndex = index;
                    });
                  },
                  itemBuilder: (context, index) {
                    return Column(
                      children: [
                        /// Image
                        ClipRRect(
                          borderRadius: const BorderRadius.only(
                            bottomLeft: Radius.circular(24),
                            bottomRight: Radius.circular(24),
                          ),
                          child: Image.asset(
                            _pages[index]["image"]!,
                            fit: BoxFit.cover,
                            width: double.infinity,
                            height: screenHeight * 0.60,
                          ),
                        ),

                        SizedBox(height: screenHeight * 0.04),

                        /// Title
                        Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: screenWidth * 0.1,
                          ),
                          child: Text(
                            _pages[index]["title"]!,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: screenWidth * 0.065,
                              fontWeight: FontWeight.w700,
                              color: Colors.black87,
                            ),
                          ),
                        ),

                        SizedBox(height: screenHeight * 0.015),

                        /// Description
                        Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: screenWidth * 0.1,
                          ),
                          child: Text(
                            _pages[index]["desc"]!,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: screenWidth * 0.03,
                              color: Colors.grey[600],
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),

                /// Skip button
                Positioned(
                  top: statusBarHeight + 10,
                  right: 16,
                  child: CustomButton(
                    text: "Skip",
                    onTap: _skip,
                    width: screenWidth * 0.2,
                    height: screenHeight * 0.045,
                    borderRadius: 8,
                    backgroundColor: AppColors.primary.withOpacity(0.9),
                    textColor: AppColors.white,
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: screenHeight * 0.03),

          /// Dots indicator
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              _pages.length,
              (index) => Container(
                margin: EdgeInsets.symmetric(horizontal: screenWidth * 0.01),
                width:
                    _currentIndex == index
                        ? screenWidth * 0.08
                        : screenWidth * 0.015,
                height: 6,
                decoration: BoxDecoration(
                  color:
                      _currentIndex == index
                          ? AppColors.primary
                          : AppColors.lightGrey,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
          ),

          /// Bottom button
          SafeArea(
            child: Padding(
              padding: EdgeInsets.only(
                left: screenWidth * 0.04,
                right: screenWidth * 0.04,
                bottom: screenHeight * 0.02,
              ),
              child: CustomButton(
                text:
                    _currentIndex == _pages.length - 1 ? "Get Started" : "Next",
                withShadow: true,
                onTap: _nextPage,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
