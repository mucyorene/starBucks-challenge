import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:star_bucks/utils/onboarding_features.dart';
import 'package:star_bucks/views/widgets/on_board_widget.dart';

class OnBoardingScreen extends ConsumerStatefulWidget {
  const OnBoardingScreen({super.key});

  @override
  ConsumerState<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends ConsumerState<OnBoardingScreen> {
  var activePageProvider = StateProvider<int>((ref) => 0);
  PageController pageController = PageController();

  late Timer _timer;
  int _currentPage = 0;
  final int _numPages = 2;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 3), (Timer timer) {
      if (pageController.hasClients) {
        _currentPage++;
        if (_currentPage == _numPages) {
          _currentPage = 0;
          pageController.jumpToPage(
            _currentPage,
          );
        } else {
          pageController.animateToPage(
            _currentPage,
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
          );
        }
      }
    });
  }

  @override
  void dispose() {
    pageController.dispose();
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF4BBD84),
      body: Stack(
        fit: StackFit.expand,
        children: [
          Column(
            children: [
              Padding(
                padding: EdgeInsets.only(top: 15),
                child: Center(
                  child: Container(
                    height: 110,
                    width: 135,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        color: Color(0xFF1A552C)),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Image.network(
                          "https://upload.wikimedia.org/wikipedia/en/thumb/d/d3/Starbucks_Corporation_Logo_2011.svg/1185px-Starbucks_Corporation_Logo_2011.svg.png",
                          width: 40,
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 5),
                          child: Text("STARBUCKS",
                              style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w900)),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Expanded(
                  child: PageView.builder(
                onPageChanged: (i) {
                  ref.read(activePageProvider.notifier).state = i;
                },
                itemBuilder: (context, i) {
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      OnboardingFeatures(
                        title: features[i]['title']!,
                        icon: features[i]['icon']!,
                        description: features[i]['description']!,
                        index: i,
                      ),
                    ],
                  );
                },
                controller: pageController,
                itemCount: features.length,
              ))
            ],
          ),
        ],
      ),
    );
  }
}
