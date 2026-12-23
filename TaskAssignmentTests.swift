//
//  TaskAssignmentTests.swift
//  TaskAssignmentTests
//
//  Created by Humera on 09/12/26.
//

import XCTest
@testable import TaskAssignment

final class TaskAssignmentTests: XCTestCase {

    var sut: FetchCustomerUseCase!
    var mockRepository: MockCustomerRepository!

    override func setUp() {
        super.setUp()

        mockRepository = MockCustomerRepository()

        sut = FetchCustomerUseCase(
            repository: mockRepository
        )
    }

    override func tearDown() {

        sut = nil
        mockRepository = nil

        super.tearDown()
    }

    // MARK: - Success Test

    func testFetchCustomerSuccess() async throws {

        let customer = try await sut.execute()

        XCTAssertEqual(customer.name, "Goutham")
        XCTAssertEqual(customer.id, 1)

        XCTAssertTrue(mockRepository.fetchCustomerCalled)
    }

    // MARK: - Failure Test

    func testFetchCustomerFailure() async {

        mockRepository.shouldThrowError = true

        do {

            _ = try await sut.execute()

            XCTFail("Expected error but received success")

        } catch {

            XCTAssertEqual(
                error.localizedDescription,
                "Failed to fetch customer"
            )
        }

        XCTAssertTrue(mockRepository.fetchCustomerCalled)
    }
}
