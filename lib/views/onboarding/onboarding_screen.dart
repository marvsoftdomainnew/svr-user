import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:svr/Constants/app_keys.dart';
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
    prefsService = Provider.of<SharedPreferencesService>(context, listen: false); 
  }

  final List<Map<String, String>> _pages = [
    {
      "image": "lib/assets/images/On-Board img 1.png",
      "title": "Welcome",
      "desc": "This is the first onboarding screen.",
    },
    {
      "image": "lib/assets/images/On-Board img 3.png",
      "title": "Discover",
      "desc": "Find features that make your life easier.",
    },
    {
      "image": "lib/assets/images/On-Board img 1.png",
      "title": "Get Started",
      "desc": "Let's begin your journey with us.",
    },
  ];


  // Function to navigate to the Dashboard without completing onboarding
  Future<void> _navigateToDashboard() async {
    await prefsService.setBool(AppKeys.onboardingComplete, true);
    Navigator.pushNamedAndRemoveUntil(context, AppRoutes.login, (route) => false);
  }

  // Function to navigate to the next page in the onboarding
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

  void _skip() {
    _navigateToDashboard();
  }

  Widget _buildPage(Map<String, String> page) {
    return Stack(
      fit: StackFit.expand,
      children: [
        Image.asset(
          page["image"]!,
          fit: BoxFit.fill,
        ),
        Container(color: Colors.black.withOpacity(0.2)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 100),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                page["title"]!,
                style: const TextStyle(
                  color: Colors.black,
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                page["desc"]!,
                style: const TextStyle(color: Colors.black, fontSize: 20),
              ),
            ],
          ),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          PageView.builder(
            controller: _pageController,
            itemCount: _pages.length,
            onPageChanged: (index) {
              setState(() => _currentIndex = index);
            },
            itemBuilder: (_, index) => _buildPage(_pages[index]),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              width: double.infinity,
              color: AppColors.lightPrimary.withOpacity(0.4),
              child: SafeArea(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(
                        _pages.length,
                            (index) => Container(
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          width: 10,
                          height: 10,
                          decoration: BoxDecoration(
                            color: _currentIndex == index ? AppColors.darkprimary : AppColors.white,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        TextButton(
                          onPressed: _skip,
                          child: const Text("Skip", style: TextStyle(color: AppColors.darkprimary,
                          fontSize: 20)),
                        ),
                        TextButton(
                          onPressed: _nextPage,
                          child: Text(
                            _currentIndex == _pages.length - 1 ? "Get Started" : "Next",
                            style: const TextStyle(color: AppColors.darkprimary,fontSize: 20),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
