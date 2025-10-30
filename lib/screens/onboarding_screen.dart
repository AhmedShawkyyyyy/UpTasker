import 'package:flutter/material.dart';
import 'package:uptasker/config/theme.dart';
import 'package:uptasker/models/onboarding_data.dart';
import 'package:uptasker/widgets/custom_button.dart';
import 'package:uptasker/widgets/skip_button.dart';
import 'package:uptasker/widgets/page_indicator.dart';
import 'package:uptasker/screens/welcome_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.primaryNavy,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (index) {
                  setState(() => _currentPage = index);
                },
                itemCount: OnboardingData.pages.length,
                itemBuilder: (context, index) {
                  return _buildPage(OnboardingData.pages[index]);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPage(OnboardingData data) {
    bool isLastPage = _currentPage == OnboardingData.pages.length - 1;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: AppTheme.white,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 8, top: 4),
              child: Align(
                alignment: Alignment.topLeft,
                child: SkipButton(onPressed: _skipToWelcome),
              ),
            ),

            SizedBox(
              height: MediaQuery.of(context).size.height * 0.4,
              child: Center(
                child: Image.asset(
                  data.image,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) => Container(
                    height: 200,
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Icon(Icons.image, size: 80, color: Colors.grey[400]),
                  ),
                ),
              ),
            ),

            PageIndicator(
              currentPage: _currentPage,
              totalPages: OnboardingData.pages.length,
            ),

            const SizedBox(height: 28),

            const Text(
              '',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: AppTheme.primaryNavy,
              ),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 28),

            Text(
              data.description,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w400,
                color: AppTheme.textGrey,
                height: 2,
              ),
              textAlign: TextAlign.center,
            ),

            const Spacer(),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                if (_currentPage > 0)
                  SkipButton(
                    text: 'BACK',
                    onPressed: () {
                      _pageController.previousPage(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                      );
                    },
                  ),

                if (_currentPage > 0) const SizedBox(width: 16),

                if (_currentPage == 0)
                  Expanded(
                    child: CustomButton(
                      text: 'NEXT',
                      onPressed: () {
                        _pageController.nextPage(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                        );
                      },
                      isPrimary: true,
                      width: double.infinity,
                    ),
                  )
                else
                  CustomButton(
                    text: isLastPage ? 'GET STARTED' : 'NEXT',
                    onPressed: () {
                      if (isLastPage) {
                        _goToWelcome();
                      } else {
                        _pageController.nextPage(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                        );
                      }
                    },
                    isPrimary: true,
                    width: 90,
                  ),
              ],
            ),

            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  void _skipToWelcome() => _goToWelcome();

  void _goToWelcome() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const WelcomeScreen()),
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }
}