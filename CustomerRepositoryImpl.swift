//
//  CustomerRepositoryImpl.swift
//  TaskAssignment
//
//  Created by Humera on 09/12/26.
//

import Foundation

// MARK: - CustomerRepository Implementation
final class CustomerRepositoryImpl: CustomerRepository {

    private let remoteDataSource: CustomerDataSourceProtocol

    init(remoteDataSource: CustomerDataSourceProtocol) {
        self.remoteDataSource = remoteDataSource
    }

    func fetchCustomer() async throws -> Customer {

        let users = try await remoteDataSource.fetchUsers()

        guard let firstUser = users.first else {
            throw NetworkError.invalidResponse
        }

        return firstUser.toDomain()
    }
}
