//
//  SessionManager.swift
//  ShiftTestApp
//
//  Created by Илья Востров on 03.08.2025.
//

import Foundation

class SessionManager {
    static let shared = SessionManager()
    private let userDefaults = UserDefaults.standard
    private let kUserNameKey = "cachedUserName"
    private let kIsLoggedInKey = "isLoggedIn"

    func saveUser(name: String) {
        userDefaults.set(name, forKey: kUserNameKey)
        userDefaults.set(true, forKey: kIsLoggedInKey)
    }

    func getCachedName() -> String? {
        return userDefaults.bool(forKey: kIsLoggedInKey) ? userDefaults.string(forKey: kUserNameKey) : nil
    }

    func clearSession() {
        userDefaults.set(false, forKey: kIsLoggedInKey)
        userDefaults.removeObject(forKey: kUserNameKey)
    }
}
