//
//  RegistrationPresenterProtocol.swift
//  ShiftTestApp
//
//  Created by Илья Востров on 03.08.2025.
//


import UIKit

protocol RegistrationPresenterProtocol {
    func registerButtonTapped()
    func allFieldsValid() -> Bool
    func updateFieldValidation()
}

class RegistrationPresenter: RegistrationPresenterProtocol {
    weak var view: RegistrationViewProtocol?
    private let registrationService = RegistrationService()
    private var firstName = ""
    private var lastName = ""
    private var birthDate = Date()
    private var password = ""
    private var confirmPassword = ""

    func updateFieldValidation() {
        let isValid = allFieldsValid()
        view?.enableRegisterButton(isValid)
    }

    func allFieldsValid() -> Bool {
        !firstName.trimmingCharacters(in: .whitespaces).isEmpty &&
        !lastName.trimmingCharacters(in: .whitespaces).isEmpty &&
        !password.isEmpty &&
        !confirmPassword.isEmpty
    }

    func registerButtonTapped() {
        let result = Validator.validateRegistration(
            firstName: firstName,
            lastName: lastName,
            birthDate: birthDate,
            password: password,
            confirmPassword: confirmPassword
        )

        switch result {
        case .success(let user):
            registrationService.saveUser(user: user)
            view?.navigateToMain()
        case .failure(let error):
            view?.showError(error.localizedDescription)
        }
    }

    func setFirstName(_ name: String) { firstName = name }
    func setLastName(_ name: String) { lastName = name }
    func setBirthDate(_ date: Date) {birthDate = date }
    func setPassword(_ pass: String) { password = pass }
    func setConfirmPassword(_ pass: String) { confirmPassword = pass }
}

