//
//  LoginViewModel.swift
//  TaskAssignment
//
//  Created by Humera on 09/12/26.
//


import Foundation
import Combine

enum LoginState: Equatable {
    case idle
    case success
    case failure(String)
}

@MainActor
final class LoginViewModel: ObservableObject {

    @Published var username = ""
    @Published var password = ""
    @Published private(set) var state: LoginState = .idle

    private let sessionManager: SessionManager

    init(sessionManager: SessionManager) {
        self.sessionManager = sessionManager
    }

    func login() {

        guard !username.trimmingCharacters(
            in: .whitespacesAndNewlines
        ).isEmpty else {
            state = .failure("Please enter username.")
            return
        }

        guard !password.isEmpty else {
            state = .failure("Please enter password.")
            return
        }

        let authenticated = sessionManager.login(
            username: username,
            password: password
        )

        if authenticated {
            state = .success
        } else {
            state = .failure("Invalid username or password.")
        }
    }
}
