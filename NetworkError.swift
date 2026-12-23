//
//  NetworkError.swift
//  TaskAssignment
//
//  Created by Humera on 09/12/26.
//


import Foundation

enum APIEndpoint {
    case users

    var url: URL? {
        switch self {
        case .users:
            return URL(
                string: "https://jsonplaceholder.typicode.com/users"
            )
        }
    }
}


enum NetworkError: Error, LocalizedError {
    case invalidURL
    case invalidResponse
    case serverError(Int)
    case decodingError
    case unknown

    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "Invalid API URL."

        case .invalidResponse:
            return "Invalid server response."

        case .serverError(let code):
            return "Server returned status code \(code)."

        case .decodingError:
            return "Unable to process customer information."

        case .unknown:
            return "Something went wrong. Please try again."
        }
    }
}
