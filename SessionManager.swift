//
//  SessionManager.swift
//  TaskAssignment
//
//  Created by Humera on 09/12/26.
//


import Foundation
import Combine

@MainActor
final class SessionManager: ObservableObject {

    @Published private(set) var isAuthenticated = false

    func login(
        username: String,
        password: String
    ) -> Bool {

        guard username == "testuser",
              password == "Password123" else {
            return false
        }

        isAuthenticated = true
        return true
    }

    func logout() {
        isAuthenticated = false
    }
}
