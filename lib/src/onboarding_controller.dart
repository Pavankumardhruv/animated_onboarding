import 'package:flutter/material.dart';

class OnboardingController {
  final PageController pageController;
  final ValueNotifier<int> currentPage = ValueNotifier<int>(0);
  final int totalPages;
  final VoidCallback? onFinish;

  OnboardingController({
    required this.totalPages,
    this.onFinish,
    int initialPage = 0,
  }) : pageController = PageController(initialPage: initialPage) {
    currentPage.value = initialPage;
  }

  bool get isFirstPage => currentPage.value == 0;
  bool get isLastPage => currentPage.value == totalPages - 1;
  double get progress => (currentPage.value + 1) / totalPages;

  void next() {
    if (isLastPage) {
      onFinish?.call();
    } else {
      pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOutCubic,
      );
    }
  }

  void previous() {
    if (!isFirstPage) {
      pageController.previousPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOutCubic,
      );
    }
  }

  void goToPage(int index) {
    pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOutCubic,
    );
  }

  void onPageChanged(int index) {
    currentPage.value = index;
  }

  void dispose() {
    pageController.dispose();
    currentPage.dispose();
  }
}
