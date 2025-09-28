# 🤖 NoteAI Mobile App Automation

[![Robot Framework](https://img.shields.io/badge/Robot%20Framework-6.1.1-blue)](https://robotframework.org/)
[![Appium](https://img.shields.io/badge/Appium-2.5.0-green)](https://appium.io/)
[![iOS](https://img.shields.io/badge/iOS-17.2%2B-lightgrey)](https://developer.apple.com/ios/)
[![Android](https://img.shields.io/badge/Android-API%2014%2B-brightgreen)](https://developer.android.com/)

This project contains comprehensive Robot Framework automation tests for the **NoteAI mobile application**, covering the complete end-to-end user journey from app launch to advanced AI features using the **Page Object Model (POM)** design pattern.

## App Information

- **Android**: https://play.google.com/store/apps/details?id=com.hubx.noteai&hl=en
- **iOS**: https://apps.apple.com/app/id6736834691

## 🌟 Key Features

- **Page Object Model (POM)** - Maintainable and reusable test architecture
- **Cross-Platform Support** - iOS and Android testing
- **Complete E2E Coverage** - All 11 critical user journey steps
- **AI Feature Testing** - Audio transcription, translation, and quiz generation
- **Professional Reporting** - Detailed HTML reports with screenshots
- **Parallel Test Execution** - Individual and grouped test runs
- **CI/CD Ready** - Easy integration with automation pipelines

## 📱 Test Coverage

The automation suite covers the following user flow:

1. **App Launch**: Launch the NoteAI application
2. **Terms & Privacy**: Verify Terms of Use and Privacy Policy screens from Get Started
3. **Navigation**: Return to Get Started screen
4. **Onboarding**: Complete the onboarding steps
5. **Free Trial**: Start the 3-Day Free Trial from paywall
6. **Home Screen**: Verify landing on Home screen
7. **Audio Upload**: Create a note using Audio Upload feature
8. **Note Details**: Open Note Details screen for the created note
9. **Translation**: Use Note Tools to translate the note into any language
10. **Translated Note**: Open Note Details screen for the translated note
11. **Quiz Generation**: Use Note Tools to successfully generate a quiz

## Project Structure

```
NOTEAI_Automation/
├── config/
│   ├── capabilities.yaml      # Device and app configuration
│   └── test_data.py           # Test data and constants
├── resources/
│   ├── common.robot           # Common keywords and utilities
│   └── page_objects/          # Page object model files
│       ├── get_started_page.robot
│       ├── onboarding_page.robot
│       ├── paywall_page.robot
│       ├── home_page.robot
│       ├── audio_upload_page.robot
│       └── note_details_page.robot
├── tests/
│   ├── noteai_end_to_end_test.robot      # Main E2E test
│   └── individual_feature_tests.robot    # Individual feature tests
├── requirements.txt           # Python dependencies
└── README.md                 # This file
```

## Prerequisites

1. **Python 3.8+**
2. **Appium Server 2.0+**
3. **Android SDK** (for Android testing)
4. **Xcode** (for iOS testing)
5. **Physical device or emulator/simulator**

## Setup Instructions

### 1. Install Dependencies

```bash
# Clone or download the project
cd NOTEAI_Automation

# Install Python dependencies
pip install -r requirements.txt
```

### 2. Configure Appium Server

```bash
# Install Appium globally
npm install -g appium

# Install required drivers
appium driver install xcuitest     # For iOS
appium driver install uiautomator2 # For Android

# Start Appium server
appium --port 4723
```

### 3. Configure Device Capabilities

Edit `config/capabilities.yaml` to match your device setup:

#### For Android:
- Set correct `platformVersion`
- Set correct `deviceName`
- Update `app` path to your NoteAI APK file
- Ensure `appPackage` and `appActivity` are correct

#### For iOS:
- Set correct `platformVersion`
- Set correct `deviceName`
- Update `app` path to your NoteAI app file
- Ensure `bundleId` is correct

### 4. Prepare Test Environment

#### Android Setup:
```bash
# Enable USB debugging on device
# Connect device via USB or start emulator
adb devices  # Verify device is connected
```

#### iOS Setup:
```bash
# For real device: Configure development team and provisioning
# For simulator: Start iOS simulator
xcrun simctl list devices  # List available simulators
```

## Running Tests

### Run Complete End-to-End Test

```bash
# Run main E2E test
robot tests/noteai_end_to_end_test.robot

# Run with specific platform
robot -v PLATFORM:android tests/noteai_end_to_end_test.robot
robot -v PLATFORM:ios tests/noteai_end_to_end_test.robot
```

### Run Individual Feature Tests

```bash
# Run all individual feature tests
robot tests/individual_feature_tests.robot

# Run specific test by tag
robot -i audio tests/individual_feature_tests.robot
robot -i translation tests/individual_feature_tests.robot
robot -i quiz tests/individual_feature_tests.robot
```

### Run with Custom Parameters

```bash
# Run with custom timeout
robot -v TIMEOUT:60s tests/noteai_end_to_end_test.robot

# Run with custom translation language
robot -v TRANSLATION_LANGUAGE:German tests/noteai_end_to_end_test.robot

# Generate detailed reports
robot --outputdir results tests/noteai_end_to_end_test.robot
```

## Test Data Configuration

Modify `config/test_data.py` to customize:

- **Audio test settings**: Recording duration, expected keywords
- **Translation languages**: Target languages for testing
- **Quiz generation**: Question types and counts
- **Timeouts**: Various operation timeouts

## Troubleshooting

### Common Issues

1. **App not launching**
   - Verify app path in capabilities.yaml
   - Check device connection
   - Ensure app is compatible with device OS version

2. **Element not found**
   - Verify accessibility IDs match app implementation
   - Check if app UI has changed
   - Increase implicit wait time

3. **Appium connection issues**
   - Verify Appium server is running on correct port
   - Check device capabilities configuration
   - Ensure proper drivers are installed

4. **Permission dialogs**
   - Handle system permission dialogs in test setup
   - Configure auto-grant permissions if possible

### Debugging Tips

1. **Use screenshots**: Tests automatically take screenshots on key steps
2. **Check Appium logs**: Monitor Appium server console for detailed logs
3. **Enable verbose logging**: Add `--loglevel DEBUG` to robot command
4. **Inspect elements**: Use Appium Inspector to verify element locators

## Customization

### Adding New Test Cases

1. Create new test file in `tests/` directory
2. Import required page object resources
3. Follow existing test structure and patterns

### Adding New Page Objects

1. Create new page object file in `resources/page_objects/`
2. Define element locators and keywords
3. Import in test files as needed

### Modifying Element Locators

Update locators in page object files if app UI changes:
- Use accessibility IDs when possible
- Fall back to XPath for complex elements
- Test locators with Appium Inspector

## Reports

Robot Framework generates detailed HTML reports:
- `log.html`: Detailed execution log
- `report.html`: Test execution summary
- `output.xml`: Raw test results

## Support

For issues with this automation framework:
1. Check this README for troubleshooting steps
2. Verify Appium and device setup
3. Review Robot Framework and AppiumLibrary documentation
4. Check element locators against current app version
