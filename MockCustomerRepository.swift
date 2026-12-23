//
//  MockCustomerRepository.swift
//  TaskAssignment
//
//  Created by Humera on 09/12/26.
//

import Foundation
@testable import TaskAssignment

final class MockCustomerRepository: CustomerRepository {

    var shouldThrowError = false
    var fetchCustomerCalled = false

    func fetchCustomer() async throws -> Customer {

        fetchCustomerCalled = true

        if shouldThrowError {
            throw NSError(
                domain: "CustomerError",
                code: 500,
                userInfo: [
                    NSLocalizedDescriptionKey: "Failed to fetch customer"
                ]
            )
        }

        return Customer(
            id: 1,
            name: "Goutham",
            username: "gautam123",
            email: "gotuahm@testmail.com"
        )
    }
}

