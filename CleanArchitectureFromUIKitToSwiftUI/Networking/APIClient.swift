//
//  APIClient.swift
//  CleanArchitectureFromUIKitToSwiftUI
//
//  Created by Jair Ramírez-Gaston on 6/03/26.
//

import Foundation

protocol APIClientProtocol {
    func request() -> String
}

final class APIClient: APIClientProtocol {
    func request() -> String {
       "Data of user from API 🛜"
    }
}
