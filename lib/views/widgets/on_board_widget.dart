import 'package:flutter/material.dart';

class OnboardingFeatures extends StatelessWidget {
  final String title;
  final String description;
  final String icon;
  final int index;

  const OnboardingFeatures({
    super.key,
    required this.title,
    required this.icon,
    required this.description,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            icon,
            fit: BoxFit.cover,
            height: MediaQuery.of(context).size.height * 0.5,
          ),
        ],
      ),
    );
  }
}
