//
//  Repositiory.swift
//  TaskAssignment
//
//  Created by Humera on 09/12/26.
//


import Foundation

protocol CustomerRepository {
    func fetchCustomer() async throws -> Customer
}


struct FetchCustomerUseCase {
    private let repository: CustomerRepository

    init(repository: CustomerRepository) {
        self.repository = repository
    }

    func execute() async throws -> Customer {
        try await repository.fetchCustomer()
    }
}
