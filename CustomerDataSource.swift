//
//  CustomerDataSource.swift
//  TaskAssignment
//
//  Created by Humera on 09/12/26.
//


import Foundation

struct CustomerDTO: Decodable {
    let id: Int
    let name: String
    let username: String
    let email: String

    func toDomain() -> Customer {
        Customer(
            id: id,
            name: name,
            username: username,
            email: email
        )
    }
}
