//
//  RemoteDataSource.swift
//  TaskAssignment
//
//  Created by Humera on 09/12/26.
//


import Foundation


protocol CustomerDataSourceProtocol {
    func fetchUsers() async throws -> [CustomerDTO]
}

final class CustomerRemoteDataSource:
    CustomerDataSourceProtocol {

    private let apiClient: APIServiceProtocol

    init(apiClient: APIServiceProtocol) {
        self.apiClient = apiClient
    }

    func fetchUsers() async throws -> [CustomerDTO] {
        try await apiClient.request(
            .users,
            responseType: [CustomerDTO].self
        )
    }
}

