//
//  Validator.swift
//  ShiftTestApp
//
//  Created by Илья Востров on 03.08.2025.
//

import Foundation

enum ValidationError: LocalizedError {
    case emptyFirstName
    case shortFirstName
    case emptyLastName
    case shortLastName
    case invalidBirthDate
    case emptyPassword
    case weakPassword
    case passwordsDoNotMatch

    var errorDescription: String? {
        switch self {
        case .emptyFirstName: return "Имя не может быть пустым"
        case .shortFirstName: return "Имя должно быть не менее 2 символов"
        case .emptyLastName: return "Фамилия не может быть пустой"
        case .shortLastName: return "Фамилия должна быть не менее 2 символов"
        case .invalidBirthDate: return "Дата рождения должна быть не позже сегодня"
        case .emptyPassword: return "Пароль не может быть пустым"
        case .weakPassword: return "Пароль должен содержать минимум 8 символов, цифру и заглавную букву"
        case .passwordsDoNotMatch: return "Пароли не совпадают"
        }
    }
}

// Utils/Validator.swift
class Validator {
    static func validateRegistration(
        firstName: String,
        lastName: String,
        birthDate: Date,
        password: String,
        confirmPassword: String
    ) -> Result<User, ValidationError> {
        guard !firstName.trimmingCharacters(in: .whitespaces).isEmpty else {
            return .failure(.emptyFirstName)
        }
        guard firstName.count >= 2 else {
            return .failure(.shortFirstName)
        }

        guard !lastName.trimmingCharacters(in: .whitespaces).isEmpty else {
            return .failure(.emptyLastName)
        }
        guard lastName.count >= 2 else {
            return .failure(.shortLastName)
        }

        guard birthDate <= Date() else {
            return .failure(.invalidBirthDate)
        }

        guard !password.isEmpty else {
            return .failure(.emptyPassword)
        }
        guard password.count >= 8,
              password.rangeOfCharacter(from: .decimalDigits) != nil,
              password.rangeOfCharacter(from: .uppercaseLetters) != nil else {
            return .failure(.weakPassword)
        }

        guard password == confirmPassword else {
            return .failure(.passwordsDoNotMatch)
        }

        let user = User(
            firstName: firstName,
            lastName: lastName,
            birthDate: birthDate,
            password: password
        )
        return .success(user)
    }
}
