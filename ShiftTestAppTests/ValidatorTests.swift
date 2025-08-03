//
//  ValidatorTests.swift
//  ShiftTestApp
//
//  Created by Илья Востров on 03.08.2025.
//

import XCTest
@testable import ShiftTestApp

class ValidatorTests: XCTestCase {

    func testValidRegistration() {
        let result = Validator.validateRegistration(
            firstName: "John",
            lastName: "Doe",
            birthDate: Date().addingTimeInterval(-60*60*24*365*30),
            password: "Password123",
            confirmPassword: "Password123"
        )

        switch result {
        case .success(let user):
            XCTAssertEqual(user.firstName, "John")
            XCTAssertEqual(user.lastName, "Doe")
        case .failure(let error):
            XCTFail("Ожидался успех, но получена ошибка: \(error)")
        }
    }

    func testEmptyFirstName() {
        let result = Validator.validateRegistration(
            firstName: "",
            lastName: "Doe",
            birthDate: Date(),
            password: "Password123",
            confirmPassword: "Password123"
        )

        switch result {
        case .success:
            XCTFail("Ожидалась ошибка, но регистрация прошла успешно")
        case .failure(let error):
            XCTAssertEqual(error, .emptyFirstName)
        }
    }

    func testShortFirstName() {
        let result = Validator.validateRegistration(
            firstName: "A",
            lastName: "Doe",
            birthDate: Date(),
            password: "Password123",
            confirmPassword: "Password123"
        )

        switch result {
        case .success:
            XCTFail("Ожидалась ошибка, но регистрация прошла успешно")
        case .failure(let error):
            XCTAssertEqual(error, .shortFirstName)
        }
    }

    func testEmptyLastName() {
        let result = Validator.validateRegistration(
            firstName: "John",
            lastName: "",
            birthDate: Date(),
            password: "Password123",
            confirmPassword: "Password123"
        )

        switch result {
        case .success:
            XCTFail("Ожидалась ошибка, но регистрация прошла успешно")
        case .failure(let error):
            XCTAssertEqual(error, .emptyLastName)
        }
    }

    func testShortLastName() {
        let result = Validator.validateRegistration(
            firstName: "John",
            lastName: "X",
            birthDate: Date(),
            password: "Password123",
            confirmPassword: "Password123"
        )

        switch result {
        case .success:
            XCTFail("Ожидалась ошибка, но регистрация прошла успешно")
        case .failure(let error):
            XCTAssertEqual(error, .shortLastName)
        }
    }

    func testFutureBirthDate() {
        let result = Validator.validateRegistration(
            firstName: "John",
            lastName: "Doe",
            birthDate: Date().addingTimeInterval(60*60*24), 
            password: "Password123",
            confirmPassword: "Password123"
        )

        switch result {
        case .success:
            XCTFail("Ожидалась ошибка, но регистрация прошла успешно")
        case .failure(let error):
            XCTAssertEqual(error, .invalidBirthDate)
        }
    }

    func testEmptyPassword() {
        let result = Validator.validateRegistration(
            firstName: "John",
            lastName: "Doe",
            birthDate: Date(),
            password: "",
            confirmPassword: "Password123"
        )

        switch result {
        case .success:
            XCTFail("Ожидалась ошибка, но регистрация прошла успешно")
        case .failure(let error):
            XCTAssertEqual(error, .emptyPassword)
        }
    }

    func testWeakPassword_NoUppercase() {
        let result = Validator.validateRegistration(
            firstName: "John",
            lastName: "Doe",
            birthDate: Date(),
            password: "password123",
            confirmPassword: "password123"
        )

        switch result {
        case .success:
            XCTFail("Ожидалась ошибка, но регистрация прошла успешно")
        case .failure(let error):
            XCTAssertEqual(error, .weakPassword)
        }
    }

    func testWeakPassword_NoDigit() {
        let result = Validator.validateRegistration(
            firstName: "John",
            lastName: "Doe",
            birthDate: Date(),
            password: "PasswordABC",
            confirmPassword: "PasswordABC"
        )

        switch result {
        case .success:
            XCTFail("Ожидалась ошибка, но регистрация прошла успешно")
        case .failure(let error):
            XCTAssertEqual(error, .weakPassword)
        }
    }

    func testShortPassword() {
        let result = Validator.validateRegistration(
            firstName: "John",
            lastName: "Doe",
            birthDate: Date(),
            password: "Pass12",
            confirmPassword: "Pass12"
        )

        switch result {
        case .success:
            XCTFail("Ожидалась ошибка, но регистрация прошла успешно")
        case .failure(let error):
            XCTAssertEqual(error, .weakPassword)
        }
    }

    func testPasswordsDoNotMatch() {
        let result = Validator.validateRegistration(
            firstName: "John",
            lastName: "Doe",
            birthDate: Date(),
            password: "Password123",
            confirmPassword: "WrongPass123"
        )

        switch result {
        case .success:
            XCTFail("Ожидалась ошибка, но регистрация прошла успешно")
        case .failure(let error):
            XCTAssertEqual(error, .passwordsDoNotMatch)
        }
    }
}
