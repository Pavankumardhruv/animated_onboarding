import 'package:flutter/material.dart';

import 'onboarding_controller.dart';
import 'onboarding_page_model.dart';

class AnimatedOnboarding extends StatefulWidget {
  final List<OnboardingPageModel> pages;
  final VoidCallback onFinish;
  final String finishButtonText;
  final String nextButtonText;
  final String skipButtonText;
  final bool showSkip;
  final bool showProgressBar;
  final Color? activeColor;
  final Color? inactiveColor;
  final TextStyle? titleStyle;
  final TextStyle? descriptionStyle;
  final BorderRadius? buttonBorderRadius;

  const AnimatedOnboarding({
    super.key,
    required this.pages,
    required this.onFinish,
    this.finishButtonText = 'Get Started',
    this.nextButtonText = 'Next',
    this.skipButtonText = 'Skip',
    this.showSkip = true,
    this.showProgressBar = true,
    this.activeColor,
    this.inactiveColor,
    this.titleStyle,
    this.descriptionStyle,
    this.buttonBorderRadius,
  });

  @override
  State<AnimatedOnboarding> createState() => _AnimatedOnboardingState();
}

class _AnimatedOnboardingState extends State<AnimatedOnboarding>
    with TickerProviderStateMixin {
  late final OnboardingController _controller;
  late final AnimationController _fadeController;
  late final AnimationController _slideController;
  late final Animation<double> _fadeAnimation;
  late final Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _controller = OnboardingController(
      totalPages: widget.pages.length,
      onFinish: widget.onFinish,
    );

    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _slideController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );

    _fadeAnimation = CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeIn,
    );
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.1),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _slideController,
      curve: Curves.easeOutCubic,
    ));

    _fadeController.forward();
    _slideController.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    _fadeController.dispose();
    _slideController.dispose();
    super.dispose();
  }

  void _onPageChanged(int index) {
    _controller.onPageChanged(index);
    _fadeController.reset();
    _slideController.reset();
    _fadeController.forward();
    _slideController.forward();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final activeColor = widget.activeColor ?? theme.colorScheme.primary;
    final inactiveColor = widget.inactiveColor ?? theme.colorScheme.surfaceContainerHighest;

    return ValueListenableBuilder<int>(
      valueListenable: _controller.currentPage,
      builder: (context, currentPage, _) {
        final page = widget.pages[currentPage];
        final bgColor = page.backgroundColor ?? theme.scaffoldBackgroundColor;

        return AnimatedContainer(
          duration: const Duration(milliseconds: 400),
          color: bgColor,
          child: SafeArea(
            child: Column(
              children: [
                _buildHeader(activeColor),
                Expanded(
                  child: PageView.builder(
                    controller: _controller.pageController,
                    onPageChanged: _onPageChanged,
                    itemCount: widget.pages.length,
                    itemBuilder: (context, index) => _buildPage(
                      widget.pages[index],
                      theme,
                    ),
                  ),
                ),
                if (widget.showProgressBar)
                  _buildProgressBar(activeColor, inactiveColor),
                _buildDots(activeColor, inactiveColor),
                _buildButtons(currentPage, activeColor, theme),
                const SizedBox(height: 24),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildHeader(Color activeColor) {
    if (!widget.showSkip) return const SizedBox(height: 16);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Align(
        alignment: Alignment.centerRight,
        child: TextButton(
          onPressed: widget.onFinish,
          child: Text(
            widget.skipButtonText,
            style: TextStyle(color: activeColor.withValues(alpha: 0.7)),
          ),
        ),
      ),
    );
  }

  Widget _buildPage(OnboardingPageModel page, ThemeData theme) {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: SlideTransition(
        position: _slideAnimation,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (page.image != null)
                SizedBox(height: 200, child: page.image!),
              if (page.icon != null)
                Icon(page.icon, size: 120, color: page.titleColor ?? theme.colorScheme.primary),
              const SizedBox(height: 40),
              Text(
                page.title,
                textAlign: TextAlign.center,
                style: widget.titleStyle ??
                    theme.textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: page.titleColor,
                    ),
              ),
              const SizedBox(height: 16),
              Text(
                page.description,
                textAlign: TextAlign.center,
                style: widget.descriptionStyle ??
                    theme.textTheme.bodyLarge?.copyWith(
                      color: page.descriptionColor ??
                          theme.textTheme.bodyLarge?.color?.withValues(alpha: 0.7),
                      height: 1.5,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProgressBar(Color active, Color inactive) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 8),
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: _controller.progress),
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOutCubic,
        builder: (context, value, _) {
          return ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: value,
              backgroundColor: inactive,
              valueColor: AlwaysStoppedAnimation(active),
              minHeight: 4,
            ),
          );
        },
      ),
    );
  }

  Widget _buildDots(Color active, Color inactive) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(widget.pages.length, (index) {
          final isActive = index == _controller.currentPage.value;
          return GestureDetector(
            onTap: () => _controller.goToPage(index),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: const EdgeInsets.symmetric(horizontal: 4),
              width: isActive ? 24 : 8,
              height: 8,
              decoration: BoxDecoration(
                color: isActive ? active : inactive,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildButtons(int currentPage, Color activeColor, ThemeData theme) {
    final isLast = currentPage == widget.pages.length - 1;
    final borderRadius = widget.buttonBorderRadius ?? BorderRadius.circular(12);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Row(
        children: [
          if (!_controller.isFirstPage)
            Expanded(
              child: OutlinedButton(
                onPressed: _controller.previous,
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: activeColor),
                  shape: RoundedRectangleBorder(borderRadius: borderRadius),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: const Text('Back'),
              ),
            ),
          if (!_controller.isFirstPage) const SizedBox(width: 12),
          Expanded(
            flex: 2,
            child: ElevatedButton(
              onPressed: _controller.next,
              style: ElevatedButton.styleFrom(
                backgroundColor: activeColor,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: borderRadius),
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: Text(isLast ? widget.finishButtonText : widget.nextButtonText),
            ),
          ),
        ],
      ),
    );
  }
}
