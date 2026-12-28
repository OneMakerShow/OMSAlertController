
<p align="center">
  <img src="Documentation/Assets/OMSAlertController-ProductCover.png" width="360" alt="OMSAlertController by One Maker Show">
</p>

<h1 align="center">OMSAlertController</h1>

<p align="center">
  A customizable alert controller for UIKit.
</p>

<p align="center">
  <img src="https://img.shields.io/badge/iOS-15.0%2B-black" alt="iOS 15+">
  <img src="https://img.shields.io/badge/Swift_Tools-5.9%2B-orange" alt="Swift Tools 5.9+">
  <img src="https://img.shields.io/badge/SPM-compatible-brightgreen" alt="Swift Package Manager">
  <img src="https://img.shields.io/badge/License-MIT-lightgrey" alt="MIT License">
</p>

## Introduction

OMSAlertController is an independent, open-source UIKit library for presenting customizable alerts in iOS applications.

It is based on [PMAlertController](https://github.com/pmusolino/PMAlertController), originally created by Paolo Musolino.

The project continues the original work with a focus on modern iOS compatibility, Swift Package Manager integration, maintainability, and future development.

The initial development phase preserves the original functionality and visual behavior while introducing a modern package structure, a standalone demo application, and automated unit tests.

OMSAlertController is maintained by Mattia Confalonieri as part of One Maker Show.

## Preview

<p align="center">
  <img src="Documentation/Assets/standard-alert.png" width="30%" alt="Standard Alert">
  <img src="Documentation/Assets/walkthrough.png" width="30%" alt="Walkthrough">
  <img src="Documentation/Assets/alert-with-image.png" width="30%" alt="Alert with Image">
</p>

<p align="center">
  <img src="Documentation/Assets/multiple-actions.png" width="30%" alt="Multiple Actions">
  <img src="Documentation/Assets/multiple-text-fields.png" width="30%" alt="Multiple Text Fields">
  <img src="Documentation/Assets/custom-colors.png" width="30%" alt="Custom Colors">
</p>

All screenshots are captured directly from the included demo application.

## Features

- Standard alert and walkthrough presentation styles.
- Optional title, description, and header image.
- Customizable fonts, colors, dimensions, and spacing.
- Automatic horizontal or vertical action layout.
- Default and cancel action styles.
- Action callbacks using Swift closures.
- Individually customizable and disableable actions.
- Support for multiple text fields.
- Support for custom UITextField instances.
- Configurable background tap dismissal.
- Optional gravity-based dismissal animation using UIKit Dynamics.
- Keyboard avoidance.
- Swift Package Manager support.
- No third-party dependencies.
- Standalone UIKit demo application.
- Automated XCTest unit tests.

## Requirements

- iOS 15.0 or later.
- iPadOS 15.0 or later.
- Swift tools 5.9 or later.
- UIKit.

The library uses Swift Package Manager for distribution and resource management.

The demo application and shared test configuration were developed and verified using Xcode 27.3. Compatibility of the demo project with earlier Xcode versions has not been verified.

## Installation

### Swift Package Manager

In Xcode:

1. Select **File > Add Package Dependencies**.
2. Enter the repository URL:

   ```
   https://github.com/OneMakerShow/OMSAlertController.git
   ```

3. Select **Up to Next Major Version** and enter `1.0.0` as the minimum version.
4. Add the `OMSAlertController` library product to your application target.

Import the library:

```swift
import OMSAlertController
```

Swift Package Manager is the only supported distribution method.

CocoaPods, Carthage, and manual source integration are no longer maintained.

## Quick Start

Presenting an alert is similar to using UIKit's UIAlertController.

```swift
import UIKit
import OMSAlertController

let alert = OMSAlertController(
    title: "Hello!",
    description: "This is OMSAlertController.",
    image: nil,
    style: .alert
)

alert.addAction(
    OMSAlertAction(title: "OK", style: .default) {
        print("OK selected")
    }
)

present(alert, animated: true)
```

Create and present alerts from the main thread.

## Usage

### Presentation Styles

OMSAlertController provides two presentation styles.

| Style | Description |
| --- | --- |
| `.alert` | Standard alert with a default width of 270 points. |
| `.walkthrough` | Wider presentation using the screen width minus 36 points. |

The walkthrough style is particularly useful for onboarding, introductory messages, and explanations before system permission requests.

```swift
let alert = OMSAlertController(
    title: "Stay informed",
    description: "Enable notifications to receive updates.",
    image: UIImage(systemName: "bell.fill"),
    style: .walkthrough
)

alert.addAction(
    OMSAlertAction(title: "Continue", style: .default)
)

present(alert, animated: true)
```

### Optional Content

The title, description, and header image are optional.

```swift
let alert = OMSAlertController(
    title: nil,
    description: "A simple message.",
    image: nil,
    style: .alert
)
```

Passing `nil` hides the corresponding title or description, or removes the header image area.

### Actions

Actions are represented by `OMSAlertAction`, a customizable UIButton subclass.

Two action styles are available:

- `.default`
- `.cancel`

```swift
alert.addAction(
    OMSAlertAction(title: "Cancel", style: .cancel)
)

alert.addAction(
    OMSAlertAction(title: "Confirm", style: .default) {
        print("Confirmed")
    }
)
```

The action layout is determined automatically:

- One or two actions: horizontal layout.
- Three or more actions: vertical layout.
- Alerts containing text fields: vertical layout.

Selecting an enabled action dismisses the alert and triggers its associated callback, if provided.

Callbacks are dispatched using the original implementation's short delay. They are not guaranteed to execute after the dismissal animation has completed.

### Custom Actions

Because OMSAlertAction inherits from UIButton, individual actions can be customized using standard UIKit properties.

```swift
let deleteAction = OMSAlertAction(
    title: "Delete",
    style: .default
) {
    print("Delete selected")
}

deleteAction.setTitleColor(.systemRed, for: .normal)
deleteAction.titleLabel?.font = .boldSystemFont(ofSize: 17)

alert.addAction(deleteAction)
```

Actions can also be disabled:

```swift
let action = OMSAlertAction(
    title: "Unavailable",
    style: .default
)

action.isEnabled = false

alert.addAction(action)
```

### Text Fields

Text fields can be added using a configuration closure.

```swift
alert.addTextField { textField in
    textField?.placeholder = "Name"
    textField?.autocapitalizationType = .words
}

alert.addTextField { textField in
    textField?.placeholder = "Email"
    textField?.keyboardType = .emailAddress
    textField?.autocapitalizationType = .none
}
```

The configured text fields are available through the `textFields` property.

```swift
let fields = alert.textFields

alert.addAction(
    OMSAlertAction(title: "Save", style: .default) {
        let name = fields.first?.text ?? ""
        let email = fields.last?.text ?? ""

        print(name, email)
    }
)
```

Capturing the text fields instead of the alert itself avoids creating an unnecessary strong reference cycle.

### Custom Text Fields

An existing UITextField instance can also be supplied.

```swift
let customField = UITextField()

alert.addTextField(textField: customField) { textField in
    textField?.placeholder = "Verification code"
    textField?.keyboardType = .numberPad
}
```

### Appearance

The alert exposes its UIKit components for direct customization.

```swift
alert.alertView.backgroundColor = .white
alert.alertView.layer.cornerRadius = 16

alert.alertTitle.textColor = .black
alert.alertTitle.font = .boldSystemFont(ofSize: 22)

alert.alertDescription.textColor = .darkGray
alert.alertDescription.font = .systemFont(ofSize: 16)

alert.alertMaskBackground.backgroundColor =
    UIColor.black.withAlphaComponent(0.5)
```

The current implementation preserves the original default appearance. Automatic system appearance adaptation is planned for a future release.

### Dimensions and Spacing

Alert dimensions and internal spacing can be adjusted through the exposed layout constraints.

```swift
alert.alertViewWidthConstraint.constant = 320

alert.alertContentStackViewLeadingConstraint.constant = 24
alert.alertContentStackViewTrailingConstraint.constant = 24

alert.ALERT_STACK_VIEW_HEIGHT = 56
```

Set `ALERT_STACK_VIEW_HEIGHT` before adding actions or text fields.

### Dismissal Behavior

Background tap dismissal is disabled by default.

```swift
alert.dismissWithBackgroudTouch = true
```

The original property spelling is intentionally preserved for this release.

The gravity-based dismissal animation can also be disabled.

```swift
alert.gravityDismissAnimation = false
```

## Demo Application

The repository includes a standalone UIKit demo application with 21 interactive examples.

The examples are organized into six categories:

- Presentation styles.
- Actions.
- Text input.
- Appearance.
- Layout.
- Dismissal behavior.

To run the demo:

1. Clone the repository.
2. Open:

   ```
   Examples/OMSAlertControllerDemo/OMSAlertControllerDemo.xcodeproj
   ```

3. Select an iOS Simulator.
4. Build and run the application.

The demo uses a local Swift Package Manager dependency and does not require any additional package configuration.

Running on a physical device may require selecting your own development team in Xcode.

## Testing

OMSAlertController includes 24 automated XCTest unit tests covering:

- Alert initialization.
- Optional content.
- Presentation configuration.
- Action configuration.
- Automatic action layout.
- Text field configuration.
- Appearance customization.
- Dismissal configuration.

To run the tests:

1. Open `Package.swift` in Xcode.
2. Select the `OMSAlertController` scheme.
3. Select an iOS Simulator.
4. Choose **Product > Test**, or press **Command + U**.

A shared Xcode scheme and test plan are included in the repository.

The unit tests focus on initialization, configuration, and layout state. Visual behavior, keyboard interaction, and dismissal animations are evaluated separately through the demo application.

## Migration from PMAlertController

OMSAlertController is based on PMAlertController 4.0.1.

The initial release preserves the original implementation and most of its public API while adopting independent naming and Swift Package Manager distribution.

### 1. Remove the Original Dependency

Remove PMAlertController from your existing dependency configuration.

If your project uses CocoaPods, remove the corresponding entry from your Podfile and update your dependencies.

### 2. Install OMSAlertController

Add OMSAlertController using Swift Package Manager as described in the Installation section.

### 3. Update Imports

Before:

```swift
import PMAlertController
```

After:

```swift
import OMSAlertController
```

### 4. Update Type Names

| PMAlertController | OMSAlertController |
| --- | --- |
| `PMAlertController` | `OMSAlertController` |
| `PMAlertAction` | `OMSAlertAction` |
| `PMAlertControllerStyle` | `OMSAlertControllerStyle` |
| `PMAlertActionStyle` | `OMSAlertActionStyle` |

No compatibility aliases are provided.

### 5. Review Deployment Requirements

The minimum supported deployment target is now iOS 15.0.

The XIB resource is managed automatically by Swift Package Manager. No manual resource copying is required.

## Roadmap

The project follows an incremental development approach.

### Foundation

- Independent project identity.
- Modern Swift Package Manager structure.
- Updated deployment requirements.
- Preservation of the original implementation.
- Standalone demo application.
- Automated unit tests.
- Public documentation.

### Future Development

- Programmatic UIKit layout replacing the original XIB.
- Improved adaptive layout and window scene support.
- Native light and dark appearance support.
- Improved keyboard handling.
- Dynamic Type and accessibility improvements.
- More flexible action styles and states.
- Improved dismissal and callback lifecycle.
- Prevention of repeated action execution.
- Swift concurrency compatibility improvements.
- Expanded automated test coverage.

Future development will prioritize maintainability and practical functionality over unnecessary complexity.

Roadmap items are planned improvements, not features of the current release.

## Contributing

Contributions, suggestions, and constructive feedback are welcome.

- Open an issue to report a bug.
- Open an issue to suggest a feature or improvement.
- Submit a pull request to contribute code or documentation.

Please include relevant information about your iOS version, Xcode version, and steps to reproduce the issue when reporting a bug.

## Credits

### Original Author

**Paolo Musolino**

OMSAlertController is based on [PMAlertController](https://github.com/pmusolino/PMAlertController), originally created by Paolo Musolino.

The original implementation, copyright notices, and repository history have been preserved.

- [GitHub](https://github.com/pmusolino)
- [LinkedIn](https://www.linkedin.com/in/paolomusolino/)
- [Twitter](https://twitter.com/pmusolino)
- [Instagram](https://www.instagram.com/pmusolino/)
- [Facebook](https://www.facebook.com/paolomusolino)

### Fork Maintainer

**Mattia Confalonieri — One Maker Show**

Independent development, modernization, maintenance, documentation, and visual identity of OMSAlertController.

- [Website](https://onemakershow.com)
- [Instagram](https://www.instagram.com/mattia.confalonieri/)

## License

OMSAlertController is distributed under the MIT License.

The original copyright notice is retained:

Copyright (c) 2016 Paolo Musolino

See the [LICENSE](LICENSE) file for the full license text.
