//
//  LoginViewModelTests.swift
//  TaskAssignment
//
//  Created by Humera on 09/12/26.
//


import XCTest
@testable import TaskAssignment

@MainActor
final class LoginViewModelTests: XCTestCase {

    func testValidCredentialsLoginSuccessfully() {

        let session = SessionManager()
        let viewModel = LoginViewModel(
            sessionManager: session
        )

        viewModel.username = "testuser"
        viewModel.password = "Password123"

        viewModel.login()

        XCTAssertEqual(viewModel.state, .success)
        XCTAssertTrue(session.isAuthenticated)
    }

    func testInvalidCredentialsReturnFailure() {

        let session = SessionManager()
        let viewModel = LoginViewModel(
            sessionManager: session
        )

        viewModel.username = "wronguser"
        viewModel.password = "wrongpassword"

        viewModel.login()

        XCTAssertEqual(
            viewModel.state,
            .failure("Invalid username or password.")
        )

        XCTAssertFalse(session.isAuthenticated)
    }

    func testEmptyUsernameReturnsValidationError() {

        let session = SessionManager()
        let viewModel = LoginViewModel(
            sessionManager: session
        )

        viewModel.username = ""
        viewModel.password = "Password123"

        viewModel.login()

        XCTAssertEqual(
            viewModel.state,
            .failure("Please enter username.")
        )
    }
}
