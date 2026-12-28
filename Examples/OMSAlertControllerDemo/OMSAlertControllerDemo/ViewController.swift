
//
//  ViewController.swift
//  OMSAlertControllerDemo
//
//  Created by Mattia Confalonieri on 28/12/2026.
//

import UIKit
import OMSAlertController

final class ViewController: UITableViewController {

    // MARK: - Data Model

    private struct Example {
        let title: String
        let handler: () -> Void
    }

    private struct Section {
        let title: String
        let examples: [Example]
    }

    private var sections: [Section] = []

    private static let cellIdentifier = "ExampleCell"

    // MARK: - Initialization

    init() {
        super.init(style: .insetGrouped)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()

        title = "OMSAlertController"
        navigationController?.navigationBar.prefersLargeTitles = true

        tableView.register(
            UITableViewCell.self,
            forCellReuseIdentifier: Self.cellIdentifier
        )

        configureExamples()
    }

    // MARK: - Catalog Configuration

    private func configureExamples() {
        sections = [

            Section(title: "Styles", examples: [
                Example(title: "Standard Alert", handler: { [weak self] in
                    self?.showStandardAlert()
                }),
                Example(title: "Walkthrough", handler: { [weak self] in
                    self?.showWalkthrough()
                }),
                Example(title: "Alert with Image", handler: { [weak self] in
                    self?.showAlertWithImage()
                }),
                Example(title: "Description Only", handler: { [weak self] in
                    self?.showDescriptionOnly()
                })
            ]),

            Section(title: "Actions", examples: [
                Example(title: "Single Action", handler: { [weak self] in
                    self?.showSingleAction()
                }),
                Example(title: "Two Actions", handler: { [weak self] in
                    self?.showTwoActions()
                }),
                Example(title: "Multiple Actions", handler: { [weak self] in
                    self?.showMultipleActions()
                }),
                Example(title: "Custom Actions", handler: { [weak self] in
                    self?.showCustomActions()
                }),
                Example(title: "Disabled Action", handler: { [weak self] in
                    self?.showDisabledAction()
                })
            ]),

            Section(title: "Text Input", examples: [
                Example(title: "Single Text Field", handler: { [weak self] in
                    self?.showSingleTextField()
                }),
                Example(title: "Multiple Text Fields", handler: { [weak self] in
                    self?.showMultipleTextFields()
                }),
                Example(title: "Secure Text Entry", handler: { [weak self] in
                    self?.showSecureTextEntry()
                }),
                Example(title: "Custom Text Field", handler: { [weak self] in
                    self?.showCustomTextField()
                })
            ]),

            Section(title: "Appearance", examples: [
                Example(title: "Custom Colors", handler: { [weak self] in
                    self?.showCustomColors()
                }),
                Example(title: "Custom Typography", handler: { [weak self] in
                    self?.showCustomTypography()
                }),
                Example(title: "Custom Background", handler: { [weak self] in
                    self?.showCustomBackground()
                })
            ]),

            Section(title: "Layout", examples: [
                Example(title: "Custom Width", handler: { [weak self] in
                    self?.showCustomWidth()
                }),
                Example(title: "Custom Paddings", handler: { [weak self] in
                    self?.showCustomPaddings()
                }),
                Example(title: "Custom Action Height", handler: { [weak self] in
                    self?.showCustomActionHeight()
                })
            ]),

            Section(title: "Behavior", examples: [
                Example(title: "Background Dismiss", handler: { [weak self] in
                    self?.showBackgroundDismiss()
                }),
                Example(title: "Without Gravity Animation", handler: { [weak self] in
                    self?.showWithoutGravityAnimation()
                })
            ])
        ]
    }

    // MARK: - Table View Data Source

    override func numberOfSections(
        in tableView: UITableView
    ) -> Int {
        sections.count
    }

    override func tableView(
        _ tableView: UITableView,
        numberOfRowsInSection section: Int
    ) -> Int {
        sections[section].examples.count
    }

    override func tableView(
        _ tableView: UITableView,
        titleForHeaderInSection section: Int
    ) -> String? {
        sections[section].title
    }

    override func tableView(
        _ tableView: UITableView,
        cellForRowAt indexPath: IndexPath
    ) -> UITableViewCell {

        let cell = tableView.dequeueReusableCell(
            withIdentifier: Self.cellIdentifier,
            for: indexPath
        )

        let example = sections[indexPath.section].examples[indexPath.row]

        var content = cell.defaultContentConfiguration()
        content.text = example.title

        cell.contentConfiguration = content
        cell.accessoryType = .disclosureIndicator

        return cell
    }

    // MARK: - Table View Delegate

    override func tableView(
        _ tableView: UITableView,
        didSelectRowAt indexPath: IndexPath
    ) {
        tableView.deselectRow(at: indexPath, animated: true)

        let example = sections[indexPath.section].examples[indexPath.row]
        example.handler()
    }

    // MARK: - Styles

    private func showStandardAlert() {
        let alert = OMSAlertController(
            title: "Standard Alert",
            description: "A standard alert with default appearance.",
            image: nil,
            style: .alert
        )

        alert.addAction(
            OMSAlertAction(title: "OK", style: .default)
        )

        present(alert, animated: true)
    }

    private func showWalkthrough() {
        let alert = OMSAlertController(
            title: "Welcome",
            description: "The walkthrough style provides a wider layout for onboarding, permissions and longer messages.",
            image: nil,
            style: .walkthrough
        )

        alert.addAction(
            OMSAlertAction(title: "Cancel", style: .cancel)
        )

        alert.addAction(
            OMSAlertAction(title: "Continue", style: .default)
        )

        present(alert, animated: true)
    }

    private func showAlertWithImage() {
        let image = UIImage(
            systemName: "location.circle.fill"
        )?.withTintColor(
            .systemBlue,
            renderingMode: .alwaysOriginal
        )

        let alert = OMSAlertController(
            title: "Location Services",
            description: "An alert displaying an SF Symbol in its header.",
            image: image,
            style: .alert
        )

        alert.alertImage.contentMode = .scaleAspectFit

        alert.addAction(
            OMSAlertAction(title: "OK", style: .default)
        )

        present(alert, animated: true)
    }

    private func showDescriptionOnly() {
        let alert = OMSAlertController(
            title: nil,
            description: "Both the title and the image are optional. This alert displays only a description.",
            image: nil,
            style: .alert
        )

        alert.addAction(
            OMSAlertAction(title: "OK", style: .default)
        )

        present(alert, animated: true)
    }

    // MARK: - Actions

    private func showSingleAction() {
        let alert = OMSAlertController(
            title: "Single Action",
            description: "A single action with a callback.",
            image: nil,
            style: .alert
        )

        alert.addAction(
            OMSAlertAction(title: "Confirm", style: .default) {
                print("[OMSAlertControllerDemo] Confirm selected")
            }
        )

        present(alert, animated: true)
    }

    private func showTwoActions() {
        let alert = OMSAlertController(
            title: "Two Actions",
            description: "Two actions are automatically arranged horizontally.",
            image: nil,
            style: .alert
        )

        alert.addAction(
            OMSAlertAction(title: "Cancel", style: .cancel) {
                print("[OMSAlertControllerDemo] Cancel selected")
            }
        )

        alert.addAction(
            OMSAlertAction(title: "Confirm", style: .default) {
                print("[OMSAlertControllerDemo] Confirm selected")
            }
        )

        present(alert, animated: true)
    }

    private func showMultipleActions() {
        let alert = OMSAlertController(
            title: "Multiple Actions",
            description: "More than two actions are automatically arranged vertically.",
            image: nil,
            style: .alert
        )

        alert.addAction(
            OMSAlertAction(title: "First Option", style: .default) {
                print("[OMSAlertControllerDemo] First option selected")
            }
        )

        alert.addAction(
            OMSAlertAction(title: "Second Option", style: .default) {
                print("[OMSAlertControllerDemo] Second option selected")
            }
        )

        alert.addAction(
            OMSAlertAction(title: "Third Option", style: .default) {
                print("[OMSAlertControllerDemo] Third option selected")
            }
        )

        alert.addAction(
            OMSAlertAction(title: "Cancel", style: .cancel)
        )

        present(alert, animated: true)
    }

    private func showCustomActions() {
        let alert = OMSAlertController(
            title: "Custom Actions",
            description: "Actions inherit the customization capabilities of UIButton.",
            image: nil,
            style: .alert
        )

        let cancelAction = OMSAlertAction(
            title: "Cancel",
            style: .cancel
        )

        cancelAction.setTitleColor(.systemGray, for: .normal)
        cancelAction.titleLabel?.font = .systemFont(ofSize: 16)

        let deleteAction = OMSAlertAction(
            title: "Delete",
            style: .default
        ) {
            print("[OMSAlertControllerDemo] Delete selected")
        }

        deleteAction.setTitleColor(.systemRed, for: .normal)
        deleteAction.titleLabel?.font = .boldSystemFont(ofSize: 17)
        deleteAction.separator.backgroundColor = .systemRed.withAlphaComponent(0.2)

        alert.addAction(cancelAction)
        alert.addAction(deleteAction)

        present(alert, animated: true)
    }

    private func showDisabledAction() {
        let alert = OMSAlertController(
            title: "Disabled Action",
            description: "Individual actions can be disabled using the inherited UIControl API.",
            image: nil,
            style: .alert
        )

        let disabledAction = OMSAlertAction(
            title: "Unavailable",
            style: .default
        )

        disabledAction.isEnabled = false
        disabledAction.setTitleColor(.systemGray3, for: .disabled)

        alert.addAction(
            OMSAlertAction(title: "Close", style: .cancel)
        )

        alert.addAction(disabledAction)

        present(alert, animated: true)
    }

    // MARK: - Text Input

    private func showSingleTextField() {
        let alert = OMSAlertController(
            title: "Your Name",
            description: "Enter your name and confirm.",
            image: nil,
            style: .alert
        )

        alert.addTextField { textField in
            textField?.placeholder = "Name"
            textField?.autocapitalizationType = .words
        }

        let nameField = alert.textFields[0]

        alert.addAction(
            OMSAlertAction(title: "Cancel", style: .cancel)
        )

        alert.addAction(
            OMSAlertAction(title: "Confirm", style: .default) {
                print("[OMSAlertControllerDemo] Name: \(nameField.text ?? "")")
            }
        )

        present(alert, animated: true)
    }

    private func showMultipleTextFields() {
        let alert = OMSAlertController(
            title: "Contact Details",
            description: "An alert containing multiple text fields.",
            image: nil,
            style: .walkthrough
        )

        alert.addTextField { textField in
            textField?.placeholder = "First name"
            textField?.autocapitalizationType = .words
        }

        alert.addTextField { textField in
            textField?.placeholder = "Last name"
            textField?.autocapitalizationType = .words
        }

        alert.addTextField { textField in
            textField?.placeholder = "Email"
            textField?.keyboardType = .emailAddress
            textField?.autocapitalizationType = .none
            textField?.autocorrectionType = .no
        }

        let fields = alert.textFields

        alert.addAction(
            OMSAlertAction(title: "Cancel", style: .cancel)
        )

        alert.addAction(
            OMSAlertAction(title: "Save", style: .default) {
                let values = fields.map { $0.text ?? "" }
                print("[OMSAlertControllerDemo] Contact details: \(values)")
            }
        )

        present(alert, animated: true)
    }

    private func showSecureTextEntry() {
        let alert = OMSAlertController(
            title: "Password",
            description: "Enter a sample password using secure text entry.",
            image: nil,
            style: .alert
        )

        alert.addTextField { textField in
            textField?.placeholder = "Password"
            textField?.isSecureTextEntry = true
            textField?.autocapitalizationType = .none
            textField?.autocorrectionType = .no
        }

        let passwordField = alert.textFields[0]

        alert.addAction(
            OMSAlertAction(title: "Cancel", style: .cancel)
        )

        alert.addAction(
            OMSAlertAction(title: "Confirm", style: .default) {
                // Never log the contents of a password field.
                let isEmpty = passwordField.text?.isEmpty ?? true
                print("[OMSAlertControllerDemo] Password provided: \(!isEmpty)")
            }
        )

        present(alert, animated: true)
    }

    private func showCustomTextField() {
        let alert = OMSAlertController(
            title: "Custom Text Field",
            description: "A preconfigured UITextField supplied to the alert.",
            image: nil,
            style: .walkthrough
        )

        let customField = UITextField()
        customField.placeholder = "Enter a number"
        customField.borderStyle = .roundedRect
        customField.keyboardType = .numberPad
        customField.backgroundColor = .secondarySystemBackground

        alert.addTextField(textField: customField) { textField in
            textField?.font = .monospacedDigitSystemFont(
                ofSize: 20,
                weight: .medium
            )
            textField?.textColor = .label
            textField?.textAlignment = .center
        }

        alert.addAction(
            OMSAlertAction(title: "Cancel", style: .cancel)
        )

        alert.addAction(
            OMSAlertAction(title: "Confirm", style: .default) {
                print("[OMSAlertControllerDemo] Value: \(customField.text ?? "")")
            }
        )

        present(alert, animated: true)
    }

    // MARK: - Appearance

    private func showCustomColors() {
        let alert = OMSAlertController(
            title: "Custom Colors",
            description: "The alert, labels and actions can be customized individually.",
            image: nil,
            style: .alert
        )

        alert.alertView.backgroundColor = .systemIndigo
        alert.alertTitle.textColor = .white
        alert.alertDescription.textColor = .white.withAlphaComponent(0.8)

        let action = OMSAlertAction(
            title: "Continue",
            style: .default
        )

        action.setTitleColor(.white, for: .normal)
        action.separator.backgroundColor = .white.withAlphaComponent(0.25)

        alert.addAction(action)

        present(alert, animated: true)
    }

    private func showCustomTypography() {
        let alert = OMSAlertController(
            title: "Typography",
            description: "Custom fonts can be applied to the title, description and actions.",
            image: nil,
            style: .alert
        )

        alert.alertTitle.font = .systemFont(
            ofSize: 26,
            weight: .black
        )

        alert.alertDescription.font = .monospacedSystemFont(
            ofSize: 14,
            weight: .regular
        )

        let action = OMSAlertAction(
            title: "OK",
            style: .default
        )

        action.titleLabel?.font = .systemFont(
            ofSize: 18,
            weight: .semibold
        )

        alert.addAction(action)

        present(alert, animated: true)
    }

    private func showCustomBackground() {
        let alert = OMSAlertController(
            title: "Custom Background",
            description: "Customize the background mask, corner radius and shadow.",
            image: nil,
            style: .alert
        )

        alert.alertMaskBackground.image = nil
        alert.alertMaskBackground.backgroundColor = UIColor.black.withAlphaComponent(0.8)
        alert.alertMaskBackground.alpha = 1

        alert.alertView.layer.cornerRadius = 24
        alert.alertView.layer.shadowRadius = 20
        alert.alertView.layer.shadowOpacity = 0.4

        alert.addAction(
            OMSAlertAction(title: "OK", style: .default)
        )

        present(alert, animated: true)
    }

    // MARK: - Layout

    private func showCustomWidth() {
        let alert = OMSAlertController(
            title: "Custom Width",
            description: "The width constraint can be customized directly.",
            image: nil,
            style: .alert
        )

        // Keep the alert within the available presentation width.
        let availableWidth = view.bounds.width - 40
        alert.alertViewWidthConstraint.constant = min(360, availableWidth)

        alert.addAction(
            OMSAlertAction(title: "OK", style: .default)
        )

        present(alert, animated: true)
    }

    private func showCustomPaddings() {
        let alert = OMSAlertController(
            title: "Custom Paddings",
            description: "The content and action stack view spacing can be adjusted independently.",
            image: nil,
            style: .walkthrough
        )

        alert.headerViewTopSpaceConstraint.constant = 24

        alert.alertContentStackViewLeadingConstraint.constant = 24
        alert.alertContentStackViewTrailingConstraint.constant = 24
        alert.alertContentStackViewTopConstraint.constant = 24

        alert.alertActionStackViewLeadingConstraint.constant = 24
        alert.alertActionStackViewTrailingConstraint.constant = 24
        alert.alertActionStackViewTopConstraint.constant = 24
        alert.alertActionStackViewBottomConstraint.constant = 24

        alert.addAction(
            OMSAlertAction(title: "Cancel", style: .cancel)
        )

        alert.addAction(
            OMSAlertAction(title: "Continue", style: .default)
        )

        alert.view.layoutIfNeeded()

        present(alert, animated: true)
    }

    private func showCustomActionHeight() {
        let alert = OMSAlertController(
            title: "Custom Action Height",
            description: "The height of each action can be customized before adding it.",
            image: nil,
            style: .alert
        )

        alert.ALERT_STACK_VIEW_HEIGHT = 80

        alert.addAction(
            OMSAlertAction(title: "First Option", style: .default)
        )

        alert.addAction(
            OMSAlertAction(title: "Second Option", style: .default)
        )

        alert.addAction(
            OMSAlertAction(title: "Cancel", style: .cancel)
        )

        present(alert, animated: true)
    }

    // MARK: - Behavior

    private func showBackgroundDismiss() {
        let alert = OMSAlertController(
            title: "Background Dismiss",
            description: "Tap outside the alert or press Close to dismiss it.",
            image: nil,
            style: .alert
        )

        alert.dismissWithBackgroudTouch = true

        alert.addAction(
            OMSAlertAction(title: "Close", style: .cancel)
        )

        present(alert, animated: true)
    }

    private func showWithoutGravityAnimation() {
        let alert = OMSAlertController(
            title: "Without Gravity",
            description: "The gravity dismissal animation is disabled. The standard modal transition remains active.",
            image: nil,
            style: .alert
        )

        alert.gravityDismissAnimation = false

        alert.addAction(
            OMSAlertAction(title: "Close", style: .cancel)
        )

        present(alert, animated: true)
    }
}
