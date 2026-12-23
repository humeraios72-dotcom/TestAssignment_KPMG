//
//  HomeViewModel.swift
//  TaskAssignment
//
//  Created by Humera on 09/12/26.
//


import Foundation
import Combine

enum HomeState {
    case idle
    case loading
    case loaded(Customer)
    case failed(String)
}

@MainActor
final class HomeViewModel: ObservableObject {

    @Published private(set) var state: HomeState = .idle

    let accounts = BankAccount.mockAccounts

    private let fetchCustomerUseCase: FetchCustomerUseCase

    init(fetchCustomerUseCase: FetchCustomerUseCase) {
        self.fetchCustomerUseCase = fetchCustomerUseCase
    }

    func fetchCustomer() async {

        guard case .idle = state else { return }

        await loadCustomer()
    }

    func retry() async {
        await loadCustomer()
    }

    func refresh() async {
        await loadCustomer()
    }

    private func loadCustomer() async {

        state = .loading

        do {
            let customer = try await fetchCustomerUseCase.execute()
            state = .loaded(customer)

        } catch {
            state = .failed(
                error.localizedDescription
            )
        }
    }
}
