import 'package:flutter/material.dart';
import 'package:animated_onboarding/animated_onboarding.dart';

void main() => runApp(const ExampleApp());

class ExampleApp extends StatelessWidget {
  const ExampleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Animated Onboarding Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const OnboardingScreen(),
    );
  }
}

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedOnboarding(
        pages: const [
          OnboardingPageModel(
            title: 'Welcome',
            description:
                'Discover a new way to organize your life with smart tools designed for you.',
            icon: Icons.waving_hand_rounded,
            backgroundColor: Color(0xFFF3E5F5),
            titleColor: Colors.deepPurple,
          ),
          OnboardingPageModel(
            title: 'Stay Connected',
            description:
                'Keep your family and friends close with real-time updates and shared moments.',
            icon: Icons.people_rounded,
            backgroundColor: Color(0xFFE3F2FD),
            titleColor: Colors.blue,
          ),
          OnboardingPageModel(
            title: 'Track Progress',
            description:
                'Set goals, monitor your habits, and celebrate every milestone along the way.',
            icon: Icons.trending_up_rounded,
            backgroundColor: Color(0xFFE8F5E9),
            titleColor: Colors.green,
          ),
        ],
        onFinish: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Onboarding complete!')),
          );
        },
        activeColor: Colors.deepPurple,
        finishButtonText: 'Let\'s Go',
      ),
    );
  }
}
