//
//  MockRegistrationView.swift
//  ShiftTestApp
//
//  Created by Илья Востров on 03.08.2025.
//

import XCTest
@testable import ShiftTestApp

class MockRegistrationView: RegistrationViewProtocol {
    var showErrorCalled = false
    var showErrorMessage: String?
    var enableRegisterButtonCalled = false
    var enableRegisterButtonEnabled: Bool?
    var navigateToMainCalled = false

    func showError(_ message: String) {
        showErrorCalled = true
        showErrorMessage = message
    }

    func enableRegisterButton(_ enabled: Bool) {
        enableRegisterButtonCalled = true
        enableRegisterButtonEnabled = enabled
    }

    func navigateToMain() {
        navigateToMainCalled = true
    }
}

class RegistrationPresenterTests: XCTestCase {
    var presenter: RegistrationPresenter!
    var view: MockRegistrationView!

    override func setUp() {
        super.setUp()
        view = MockRegistrationView()
        presenter = RegistrationPresenter()
        presenter.view = view
    }

    func testAllFieldsValid_WhenAllFilled() {
        presenter.setFirstName("John")
        presenter.setLastName("Doe")
        presenter.setPassword("Password123")
        presenter.setConfirmPassword("Password123")

        XCTAssertTrue(presenter.allFieldsValid())
    }

    func testAllFieldsValid_Incomplete() {
        presenter.setFirstName("John")
        presenter.setLastName("Doe")
        presenter.setPassword("Password123")

        XCTAssertFalse(presenter.allFieldsValid())
    }

    func testUpdateFieldValidation_EnablesButtonWhenValid() {
        presenter.setFirstName("John")
        presenter.setLastName("Doe")
        presenter.setPassword("Password123")
        presenter.setConfirmPassword("Password123")

        presenter.updateFieldValidation()

        XCTAssertTrue(view.enableRegisterButtonCalled)
        XCTAssertTrue(view.enableRegisterButtonEnabled!)
    }

    func testRegisterButtonTapped_ValidData_Navigates() {
        presenter.setFirstName("John")
        presenter.setLastName("Doe")
        presenter.setBirthDate(Date().addingTimeInterval(-60*60*24*365*30))
        presenter.setPassword("Password123")
        presenter.setConfirmPassword("Password123")

        presenter.registerButtonTapped()

        XCTAssertTrue(view.navigateToMainCalled)
        XCTAssertFalse(view.showErrorCalled)
    }

    func testRegisterButtonTapped_InvalidData_ShowsError() {
        presenter.setFirstName("A") 
        presenter.setLastName("Doe")
        presenter.setBirthDate(Date())
        presenter.setPassword("Password123")
        presenter.setConfirmPassword("Password123")

        presenter.registerButtonTapped()

        XCTAssertTrue(view.showErrorCalled)
        XCTAssertNotNil(view.showErrorMessage)
        XCTAssertFalse(view.navigateToMainCalled)
    }
}
