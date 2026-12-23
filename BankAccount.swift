//
//  BankAccount.swift
//  TaskAssignment
//
//  Created by Humera on 09/12/26.
//


import Foundation

struct BankAccount: Identifiable, Equatable {
    let id: UUID
    let accountType: String
    let maskedNumber: String
    let balance: Decimal
    let currency: String

    init(
        id: UUID = UUID(),
        accountType: String,
        maskedNumber: String,
        balance: Decimal,
        currency: String = "£"
    ) {
        self.id = id
        self.accountType = accountType
        self.maskedNumber = maskedNumber
        self.balance = balance
        self.currency = currency
    }

    static let mockAccounts: [BankAccount] = [
        BankAccount(
            accountType: "Current Account",
            maskedNumber: "**** 1234",
            balance: 5250
        ),
        BankAccount(
            accountType: "Savings Account",
            maskedNumber: "**** 5678",
            balance: 12750
        ),
        BankAccount(
            accountType: "Credit Card",
            maskedNumber: "**** 9012",
            balance: 1200
        )
    ]
}
