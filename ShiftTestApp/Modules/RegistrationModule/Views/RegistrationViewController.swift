//
//  RegistrationViewController.swift
//  ShiftTestApp
//
//  Created by Илья Востров on 03.08.2025.
//

import UIKit

class RegistrationViewController: UIViewController {
    private let customView = RegistrationView()
    private let presenter = RegistrationPresenter()

    override func loadView() {
        view = customView
        setupDatePicker()
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Регистрация"
        presenter.view = self

        setupBindings()
    }

    private func setupBindings() {
        customView.firstNameField.addTarget(self, action: #selector(didEditFirstName), for: .editingChanged)
        customView.lastNameField.addTarget(self, action: #selector(didEditLastName), for: .editingChanged)
        customView.passwordField.addTarget(self, action: #selector(didEditPassword), for: .editingChanged)
        customView.confirmPasswordField.addTarget(self, action: #selector(didEditConfirmPassword), for: .editingChanged)
        customView.registerButton.addTarget(self, action: #selector(registerTapped), for: .touchUpInside)
    }

    private func setupDatePicker() {
        let toolbar = UIToolbar()
        toolbar.sizeToFit()
        let doneButton = UIBarButtonItem(title: "Готово", style: .done, target: self, action: #selector(donePickingDate))
        toolbar.setItems([.flexibleSpace(), doneButton], animated: false)
        customView.dateField.inputAccessoryView = toolbar

        customView.datePicker.addTarget(self, action: #selector(dateChanged), for: .valueChanged)
    }

    @objc private func donePickingDate() {
        view.endEditing(true)
    }

    @objc private func dateChanged() {
        let selectedDate = customView.datePicker.date
        customView.updateDateField(with: selectedDate)
        presenter.setBirthDate(selectedDate)
        presenter.updateFieldValidation()
    }

    @objc private func didEditFirstName() {
        presenter.setFirstName(customView.firstNameField.text ?? "")
        presenter.updateFieldValidation()
    }

    @objc private func didEditLastName() {
        presenter.setLastName(customView.lastNameField.text ?? "")
        presenter.updateFieldValidation()
    }

    @objc private func didEditPassword() {
        presenter.setPassword(customView.passwordField.text ?? "")
        presenter.updateFieldValidation()
    }

    @objc private func didEditConfirmPassword() {
        presenter.setConfirmPassword(customView.confirmPasswordField.text ?? "")
        presenter.updateFieldValidation()
    }

    @objc private func registerTapped() {
        presenter.registerButtonTapped()
    }
}
extension RegistrationViewController: RegistrationViewProtocol {
    func showError(_ message: String) {
        let alert = UIAlertController(title: "Ошибка", message: message, preferredStyle: .alert)
        alert.addAction(.init(title: "OK", style: .default))
        present(alert, animated: true)
    }

    func enableRegisterButton(_ enabled: Bool) {
        customView.registerButton.isEnabled = enabled
    }

    func navigateToMain() {
        let mainVC = MainViewController()
        navigationController?.setViewControllers([mainVC], animated: true)
    }
}
