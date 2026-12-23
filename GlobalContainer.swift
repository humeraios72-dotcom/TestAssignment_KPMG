//
//  Untitled.swift
//  TaskAssignment
//
//  Created by Humera on 09/12/26.
//


import Foundation
import SwiftUI

final class GlobalContainer {

    let sessionManager: SessionManager
    let fetchCustomerUseCase: FetchCustomerUseCase

    init() {

        let apiClient = APIService()

        let remoteDataSource = CustomerRemoteDataSource(
            apiClient: apiClient
        )

        let repository: CustomerRepository =
            CustomerRepositoryImpl(
                remoteDataSource: remoteDataSource
            )

        self.fetchCustomerUseCase = FetchCustomerUseCase(
            repository: repository
        )

        self.sessionManager = SessionManager()
    }
}

