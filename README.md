<p align="center">
  <h1 align="center">animated_onboarding</h1>
</p>

<p align="center">
  <strong>A beautiful, customizable multi-step onboarding widget for Flutter.</strong><br>
  Smooth page transitions, animated progress indicators, and flexible theming - zero dependencies.
</p>

<p align="center">
  <a href="https://github.com/Pavankumardhruv/animated_onboarding/blob/main/LICENSE"><img src="https://img.shields.io/github/license/Pavankumardhruv/animated_onboarding?style=flat-square" alt="License"></a>
  <img src="https://img.shields.io/badge/Flutter-3.10%2B-02569B?style=flat-square&logo=flutter" alt="Flutter">
  <img src="https://img.shields.io/badge/Dart-3.0%2B-0175C2?style=flat-square&logo=dart" alt="Dart">
  <img src="https://img.shields.io/badge/dependencies-zero-brightgreen?style=flat-square" alt="Zero Dependencies">
</p>

---

## Features

- **Smooth animations** - Fade + slide transitions on every page change
- **Animated progress bar** - Shows how far along the user is
- **Expandable dot indicators** - Active dot stretches, tappable to jump
- **Per-page theming** - Each page can have its own background, title, and description colors
- **Image or icon** - Use any widget as the page hero, or a simple Material icon
- **Customizable buttons** - Skip, back, next, and finish with custom text and styling
- **Controller access** - Navigate programmatically with `OnboardingController`
- **Zero dependencies** - Only depends on Flutter SDK

## Quick Start

```dart
AnimatedOnboarding(
  pages: const [
    OnboardingPageModel(
      title: 'Welcome',
      description: 'Discover something new.',
      icon: Icons.waving_hand_rounded,
      backgroundColor: Color(0xFFF3E5F5),
    ),
    OnboardingPageModel(
      title: 'Stay Connected',
      description: 'Keep your people close.',
      icon: Icons.people_rounded,
      backgroundColor: Color(0xFFE3F2FD),
    ),
    OnboardingPageModel(
      title: 'Get Started',
      description: 'You\'re all set. Let\'s go!',
      icon: Icons.rocket_launch_rounded,
      backgroundColor: Color(0xFFE8F5E9),
    ),
  ],
  onFinish: () => Navigator.pushReplacement(...),
  activeColor: Colors.deepPurple,
  finishButtonText: 'Let\'s Go',
)
```

## Installation

Add to your `pubspec.yaml`:

```yaml
dependencies:
  animated_onboarding:
    git:
      url: https://github.com/Pavankumardhruv/animated_onboarding.git
```

Then run:

```bash
flutter pub get
```

## API Reference

### AnimatedOnboarding

| Parameter | Type | Default | Description |
|---|---|---|---|
| `pages` | `List<OnboardingPageModel>` | required | List of onboarding pages |
| `onFinish` | `VoidCallback` | required | Called when the user completes onboarding |
| `finishButtonText` | `String` | `'Get Started'` | Text for the final page button |
| `nextButtonText` | `String` | `'Next'` | Text for the next button |
| `skipButtonText` | `String` | `'Skip'` | Text for the skip button |
| `showSkip` | `bool` | `true` | Show/hide the skip button |
| `showProgressBar` | `bool` | `true` | Show/hide the animated progress bar |
| `activeColor` | `Color?` | theme primary | Color for active elements |
| `inactiveColor` | `Color?` | theme surface | Color for inactive elements |
| `titleStyle` | `TextStyle?` | headline medium | Custom title text style |
| `descriptionStyle` | `TextStyle?` | body large | Custom description text style |
| `buttonBorderRadius` | `BorderRadius?` | 12px | Button corner radius |

### OnboardingPageModel

| Parameter | Type | Required | Description |
|---|---|---|---|
| `title` | `String` | yes | Page title |
| `description` | `String` | yes | Page description |
| `image` | `Widget?` | no* | Custom image/widget |
| `icon` | `IconData?` | no* | Material icon |
| `backgroundColor` | `Color?` | no | Page background color |
| `titleColor` | `Color?` | no | Title text color |
| `descriptionColor` | `Color?` | no | Description text color |

*Either `image` or `icon` must be provided.

## Architecture

```
lib/
├── animated_onboarding.dart          # Library barrel export
└── src/
    ├── onboarding_page_model.dart    # Data model for each page
    ├── onboarding_controller.dart    # Navigation state management
    └── onboarding_widget.dart        # Main widget with animations
```

## Example

See the [example app](example/) for a complete working demo with three themed pages.

## License

MIT License - see [LICENSE](LICENSE) for details.
