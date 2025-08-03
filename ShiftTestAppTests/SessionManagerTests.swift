//
//  SessionManagerTests.swift
//  ShiftTestApp
//
//  Created by Илья Востров on 03.08.2025.
//

import XCTest
@testable import ShiftTestApp

class SessionManagerTests: XCTestCase {
    var sessionManager: SessionManager!
    var userDefaults: UserDefaults!

    override func setUp() {
        super.setUp()
        userDefaults = UserDefaults(suiteName: "test-suite")
        sessionManager = SessionManager()
        let original = UserDefaults.standard
        object_setIvar(sessionManager, class_getInstanceVariable(SessionManager.self, "userDefaults")!, userDefaults)
    }

    override func tearDown() {
        userDefaults.removePersistentDomain(forName: "test-suite")
        super.tearDown()
    }

    func testSaveAndRetrieveName() {
        sessionManager.saveUser(name: "Alice")
        let name = sessionManager.getCachedName()
        XCTAssertEqual(name, "Alice")
    }

    func testNoCachedNameWhenNotLoggedIn() {
        let name = sessionManager.getCachedName()
        XCTAssertNil(name)
    }

    func testClearSession() {
        sessionManager.saveUser(name: "Bob")
        sessionManager.clearSession()
        let name = sessionManager.getCachedName()
        XCTAssertNil(name)
    }
}
