//
//  RegistrationService.swift
//  ShiftTestApp
//
//  Created by Илья Востров on 03.08.2025.
//

class RegistrationService {
    func saveUser(user: User) {
        SessionManager.shared.saveUser(name: user.firstName)
    }
}
