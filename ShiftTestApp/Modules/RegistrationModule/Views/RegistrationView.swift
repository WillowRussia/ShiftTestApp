//
//  RegistrationView.swift
//  ShiftTestApp
//
//  Created by Илья Востров on 03.08.2025.
//

import UIKit

protocol RegistrationViewProtocol: AnyObject {
    func showError(_ message: String)
    func enableRegisterButton(_ enabled: Bool)
    func navigateToMain()
}

class RegistrationView: UIView {
    let firstNameField = UITextField()
    let lastNameField = UITextField()
    let dateField = UITextField()
    let passwordField = UITextField()
    let confirmPasswordField = UITextField()
    let registerButton = UIButton(type: .system)

    let datePicker = UIDatePicker()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func setupUI() {
        backgroundColor = .systemBackground

        [firstNameField, lastNameField, dateField, passwordField, confirmPasswordField].forEach {
            $0.borderStyle = .roundedRect
            $0.autocapitalizationType = .words
        }

        passwordField.isSecureTextEntry = true
        confirmPasswordField.isSecureTextEntry = true

        dateField.placeholder = "Выберите дату рождения"
        dateField.inputView = datePicker
        dateField.textAlignment = .center

        datePicker.datePickerMode = .date
        datePicker.preferredDatePickerStyle = .wheels
        datePicker.maximumDate = Date()

        updateDateField(with: datePicker.date)
        
        registerButton.setTitle("Регистрация", for: .normal)
        registerButton.backgroundColor = .systemBlue
        registerButton.setTitleColor(.white, for: .normal)
        registerButton.layer.cornerRadius = 8
        registerButton.isEnabled = false

        let stack = UIStackView(arrangedSubviews: [
            UILabel(text: "Имя"), firstNameField,
            UILabel(text: "Фамилия"), lastNameField,
            UILabel(text: "Дата рождения"), dateField,
            UILabel(text: "Пароль"), passwordField,
            UILabel(text: "Подтвердите пароль"), confirmPasswordField,
            registerButton
        ])
        stack.axis = .vertical
        stack.spacing = 8
        stack.translatesAutoresizingMaskIntoConstraints = false

        addSubview(stack)
        NSLayoutConstraint.activate([
            registerButton.heightAnchor.constraint(equalToConstant: 50),
            stack.topAnchor.constraint(equalTo: safeAreaLayoutGuide.topAnchor, constant: 20),
            stack.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 20),
            stack.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -20)
        ])
    }

    func updateDateField(with date: Date) {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        dateField.text = formatter.string(from: date)
    }
}

extension UILabel {
    convenience init(text: String) {
        self.init()
        self.text = text
        self.font = .systemFont(ofSize: 16, weight: .medium)
    }
}
