
//
//  OMSAlertControllerTests.swift
//  OMSAlertController
//
//  Created by Mattia Confalonieri on 28/12/2026.
//

import XCTest
import UIKit
import OMSAlertController

final class OMSAlertControllerTests: XCTestCase {

    // MARK: - Initialization

    @MainActor
    func testAlertInitialization() {
        let alert = OMSAlertController(
            title: "Test Title",
            description: "Test Description",
            image: nil,
            style: .alert
        )

        XCTAssertNotNil(alert.view)
        XCTAssertNotNil(alert.alertView)
        XCTAssertNotNil(alert.alertTitle)
        XCTAssertNotNil(alert.alertDescription)
        XCTAssertNotNil(alert.alertActionStackView)

        XCTAssertEqual(alert.alertTitle.text, "Test Title")
        XCTAssertEqual(alert.alertDescription.text, "Test Description")
        XCTAssertEqual(alert.alertViewWidthConstraint.constant, 270)
    }

    @MainActor
    func testWalkthroughInitialization() {
        let alert = makeAlert(style: .walkthrough)

        XCTAssertNotNil(alert.alertView)
        XCTAssertGreaterThan(alert.alertViewWidthConstraint.constant, 0)
    }

    @MainActor
    func testPresentationConfiguration() {
        let alert = makeAlert()

        XCTAssertEqual(alert.modalPresentationStyle, .overCurrentContext)
        XCTAssertEqual(alert.modalTransitionStyle, .crossDissolve)
    }

    // MARK: - Optional Content

    @MainActor
    func testMissingTitle() {
        let alert = OMSAlertController(
            title: nil,
            description: "Description",
            image: nil,
            style: .alert
        )

        XCTAssertTrue(alert.alertTitle.isHidden)
    }

    @MainActor
    func testMissingDescription() {
        let alert = OMSAlertController(
            title: "Title",
            description: nil,
            image: nil,
            style: .alert
        )

        XCTAssertTrue(alert.alertDescription.isHidden)
    }

    @MainActor
    func testMissingImage() {
        let alert = makeAlert()

        XCTAssertNil(alert.alertImage.image)
        XCTAssertEqual(alert.headerViewHeightConstraint.constant, 0)
    }

    @MainActor
    func testImageAssignment() {
        let image = UIImage(systemName: "star.fill")

        XCTAssertNotNil(image)

        let alert = OMSAlertController(
            title: "Title",
            description: "Description",
            image: image,
            style: .alert
        )

        XCTAssertEqual(alert.alertImage.image, image)
    }

    // MARK: - Actions

    @MainActor
    func testActionInitialization() {
        let action = OMSAlertAction(
            title: "Confirm",
            style: .default
        )

        XCTAssertEqual(action.title(for: .normal), "Confirm")
        XCTAssertEqual(action.actionStyle, .default)
        XCTAssertTrue(action.isEnabled)
    }

    @MainActor
    func testCancelActionInitialization() {
        let action = OMSAlertAction(
            title: "Cancel",
            style: .cancel
        )

        XCTAssertEqual(action.title(for: .normal), "Cancel")
        XCTAssertEqual(action.actionStyle, .cancel)
    }

    @MainActor
    func testSingleActionLayout() {
        let alert = makeAlert()

        alert.addAction(
            OMSAlertAction(title: "OK", style: .default)
        )

        XCTAssertEqual(alert.alertActionStackView.arrangedSubviews.count, 1)
        XCTAssertEqual(alert.alertActionStackView.axis, .horizontal)
        XCTAssertEqual(
            alert.alertActionStackViewHeightConstraint.constant,
            alert.ALERT_STACK_VIEW_HEIGHT
        )
    }

    @MainActor
    func testTwoActionsLayout() {
        let alert = makeAlert()

        addActions(2, to: alert)

        XCTAssertEqual(alert.alertActionStackView.arrangedSubviews.count, 2)
        XCTAssertEqual(alert.alertActionStackView.axis, .horizontal)
    }

    @MainActor
    func testMultipleActionsLayout() {
        let alert = makeAlert()

        addActions(3, to: alert)

        XCTAssertEqual(alert.alertActionStackView.arrangedSubviews.count, 3)
        XCTAssertEqual(alert.alertActionStackView.axis, .vertical)
        XCTAssertEqual(
            alert.alertActionStackViewHeightConstraint.constant,
            alert.ALERT_STACK_VIEW_HEIGHT * 3
        )
    }

    @MainActor
    func testDisabledAction() {
        let action = OMSAlertAction(
            title: "Unavailable",
            style: .default
        )

        action.isEnabled = false

        XCTAssertFalse(action.isEnabled)

        action.isEnabled = true

        XCTAssertTrue(action.isEnabled)
    }

    @MainActor
    func testCustomActionHeight() {
        let alert = makeAlert()

        alert.ALERT_STACK_VIEW_HEIGHT = 80

        addActions(3, to: alert)

        XCTAssertEqual(
            alert.alertActionStackViewHeightConstraint.constant,
            240
        )
    }

    // MARK: - Text Input

    @MainActor
    func testSingleTextField() {
        let alert = makeAlert()

        alert.addTextField { textField in
            textField?.placeholder = "Name"
            textField?.text = "Test Value"
        }

        XCTAssertEqual(alert.textFields.count, 1)
        XCTAssertEqual(alert.textFields.first?.placeholder, "Name")
        XCTAssertEqual(alert.textFields.first?.text, "Test Value")
        XCTAssertEqual(alert.alertActionStackView.axis, .vertical)
    }

    @MainActor
    func testMultipleTextFields() {
        let alert = makeAlert()

        alert.addTextField { textField in
            textField?.placeholder = "First Name"
        }

        alert.addTextField { textField in
            textField?.placeholder = "Last Name"
        }

        XCTAssertEqual(alert.textFields.count, 2)
        XCTAssertEqual(alert.textFields.first?.placeholder, "First Name")
        XCTAssertEqual(alert.textFields.last?.placeholder, "Last Name")
    }

    @MainActor
    func testSecureTextField() {
        let alert = makeAlert()

        alert.addTextField { textField in
            textField?.isSecureTextEntry = true
        }

        XCTAssertEqual(alert.textFields.first?.isSecureTextEntry, true)
    }

    @MainActor
    func testCustomTextField() {
        let alert = makeAlert()
        let customField = UITextField()

        alert.addTextField(textField: customField) { textField in
            textField?.keyboardType = .numberPad
        }

        XCTAssertTrue(alert.textFields.first === customField)
        XCTAssertEqual(alert.textFields.first?.keyboardType, .numberPad)
    }

    @MainActor
    func testTextFieldAndActionsLayout() {
        let alert = makeAlert()

        alert.addTextField { _ in }

        addActions(2, to: alert)

        XCTAssertEqual(alert.alertActionStackView.arrangedSubviews.count, 3)
        XCTAssertEqual(alert.alertActionStackView.axis, .vertical)
        XCTAssertEqual(
            alert.alertActionStackViewHeightConstraint.constant,
            alert.ALERT_STACK_VIEW_HEIGHT * 3
        )
    }

    // MARK: - Appearance

    @MainActor
    func testCustomColors() {
        let alert = makeAlert()

        alert.alertView.backgroundColor = .red
        alert.alertTitle.textColor = .white
        alert.alertDescription.textColor = .black

        XCTAssertEqual(alert.alertView.backgroundColor, .red)
        XCTAssertEqual(alert.alertTitle.textColor, .white)
        XCTAssertEqual(alert.alertDescription.textColor, .black)
    }

    @MainActor
    func testCustomWidth() {
        let alert = makeAlert()

        alert.alertViewWidthConstraint.constant = 320

        XCTAssertEqual(alert.alertViewWidthConstraint.constant, 320)
    }

    @MainActor
    func testCustomCornerRadius() {
        let alert = makeAlert()

        alert.alertView.layer.cornerRadius = 24

        XCTAssertEqual(alert.alertView.layer.cornerRadius, 24)
    }

    // MARK: - Behavior

    @MainActor
    func testDefaultDismissBehavior() {
        let alert = makeAlert()

        XCTAssertTrue(alert.gravityDismissAnimation)
        XCTAssertFalse(alert.dismissWithBackgroudTouch)
    }

    @MainActor
    func testCustomDismissBehavior() {
        let alert = makeAlert()

        alert.gravityDismissAnimation = false
        alert.dismissWithBackgroudTouch = true

        XCTAssertFalse(alert.gravityDismissAnimation)
        XCTAssertTrue(alert.dismissWithBackgroudTouch)
    }

    // MARK: - Helpers

    @MainActor
    private func makeAlert(
        style: OMSAlertControllerStyle = .alert
    ) -> OMSAlertController {
        OMSAlertController(
            title: "Test Title",
            description: "Test Description",
            image: nil,
            style: style
        )
    }

    @MainActor
    private func addActions(
        _ count: Int,
        to alert: OMSAlertController
    ) {
        for index in 0..<count {
            alert.addAction(
                OMSAlertAction(
                    title: "Action \(index + 1)",
                    style: .default
                )
            )
        }
    }
}

