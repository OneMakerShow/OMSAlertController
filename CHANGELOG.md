
# Changelog

All notable changes to OMSAlertController will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/).

## [Unreleased]

## [1.0.0] - 2026-12-28

Initial independent release of OMSAlertController, based on PMAlertController 4.0.1 by Paolo Musolino.

### Added

- Swift Package Manager support.
- Automatic XIB resource management through `Bundle.module`.
- Standalone UIKit demo application with 21 interactive examples.
- 24 automated XCTest unit tests.
- Shared Xcode scheme and test plan.
- Independent visual identity and application icon.
- Comprehensive documentation and migration guide.
- Six screenshots demonstrating actual library behavior.

### Changed

- Renamed the library and public API types to OMSAlertController.
- Raised the minimum deployment target to iOS 15.0.
- Adopted Swift tools version 5.9.
- Reorganized the repository using the standard Swift Package Manager structure.
- Updated repository configuration and Git ignore rules.

### Removed

- Legacy Xcode framework project.
- CocoaPods distribution configuration.
- Legacy Carthage distribution setup.
- Original sample application.
- Legacy Swift version configuration.
- Inherited branding and funding configuration.

### Notes

- The original alert implementation and default visual appearance are preserved.
- The original MIT license, copyright notices, author attribution, and repository history are retained.
- Swift Package Manager is the only supported distribution method.
- Native dark mode support and further UIKit modernization are planned for future releases.
