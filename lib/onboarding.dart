import 'package:concentric_transition/concentric_transition.dart';
import 'package:flutter/material.dart';

final pages = [
  const PageData(
    icon: Icons.local_hospital,
    title: "Multi Agent Medical Response System",
    subtitle: "A Smart Healthcare Assistant",
    isProjectInfo: true,
    teamMembers: [
      "Siddharth U",
      "Niriksha D",
      "S Keerthi",
      "M Junaid",
    ],
    bgColor: Color(0xff1a237e),
    textColor: Colors.white,
  ),
  const PageData(
    icon: Icons.chat,
    title: "Ask your Medical Query to the chatbot",
    bgColor: Color(0xff9c27b0),
    textColor: Colors.white,
  ),
  const PageData(
    icon: Icons.map,
    title: "Check the Local Map for the nearest Hospitals",
    bgColor: Color(0xff2196F3),
    textColor: Colors.white,
  ),
  const PageData(
    icon: Icons.local_hospital,
    title: "Reach out to the Hospitals available in your Locality",
    bgColor: Color(0xff2F8D46),
    textColor: Colors.white,
  ),
];

class ConcentricAnimationOnboarding extends StatefulWidget {
  final VoidCallback? onContinue;

  const ConcentricAnimationOnboarding({Key? key, this.onContinue})
      : super(key: key);

  @override
  State<ConcentricAnimationOnboarding> createState() =>
      _ConcentricAnimationOnboardingState();
}

class _ConcentricAnimationOnboardingState
    extends State<ConcentricAnimationOnboarding> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final lastIndex = pages.length - 1;

    return Scaffold(
      body: Stack(
        children: [
          ConcentricPageView(
            colors: pages.map((p) => p.bgColor).toList(),
            radius: screenWidth * 0.1,
            nextButtonBuilder: (context) => Padding(
              padding: const EdgeInsets.only(left: 3), // visual center
              child: Icon(Icons.navigate_next, size: screenWidth * 0.08),
            ),
            scaleFactor: 2,
            onChange: (int index) {
              setState(() {
                _currentIndex = index % pages.length;
              });
            },
            itemBuilder: (index) {
              final page = pages[index % pages.length];
              return SafeArea(child: _Page(page: page));
            },
          ),

          // Continue button shown only on last page
          if (_currentIndex == lastIndex)
            Positioned(
              left: 0,
              right: 0,
              bottom: 36,
              child: Center(
                child: ElevatedButton(
                  onPressed: widget.onContinue,
                  style: ElevatedButton.styleFrom(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 28, vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    elevation: 6,
                  ),
                  child: const Text(
                    'Continue',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class PageData {
  final String? title;
  final String? subtitle;
  final IconData? icon;
  final Color bgColor;
  final Color textColor;
  final bool isProjectInfo;
  final List<String>? teamMembers;

  const PageData({
    this.title,
    this.subtitle,
    this.icon,
    this.bgColor = Colors.white,
    this.textColor = Colors.black,
    this.isProjectInfo = false,
    this.teamMembers,
  });
}

class _Page extends StatelessWidget {
  final PageData page;

  const _Page({required this.page});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    if (page.isProjectInfo) {
      return _buildProjectInfoPage(screenHeight);
    }

    return _buildFeaturePage(screenHeight);
  }

  Widget _buildProjectInfoPage(double screenHeight) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          padding: const EdgeInsets.all(20.0),
          margin: const EdgeInsets.all(16.0),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: page.textColor,
          ),
          child: Icon(
            page.icon,
            size: screenHeight * 0.12,
            color: page.bgColor,
          ),
        ),
        const SizedBox(height: 20),
        Text(
          page.title ?? "",
          style: TextStyle(
            color: page.textColor,
            fontSize: screenHeight * 0.032,
            fontWeight: FontWeight.bold,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 8),
        Text(
          page.subtitle ?? "",
          style: TextStyle(
            color: page.textColor.withOpacity(0.8),
            fontSize: screenHeight * 0.022,
            fontWeight: FontWeight.w500,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 40),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Team Members:',
                style: TextStyle(
                  color: page.textColor,
                  fontSize: screenHeight * 0.024,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 16),
              ...?page.teamMembers?.map((member) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6.0),
                  child: Row(
                    children: [
                      Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: page.textColor,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        member,
                        style: TextStyle(
                          color: page.textColor,
                          fontSize: screenHeight * 0.02,
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildFeaturePage(double screenHeight) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          padding: const EdgeInsets.all(16.0),
          margin: const EdgeInsets.all(16.0),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: page.textColor,
          ),
          child: Icon(
            page.icon,
            size: screenHeight * 0.1,
            color: page.bgColor,
          ),
        ),
        Text(
          page.title ?? "",
          style: TextStyle(
            color: page.textColor,
            fontSize: screenHeight * 0.035,
            fontWeight: FontWeight.bold,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
