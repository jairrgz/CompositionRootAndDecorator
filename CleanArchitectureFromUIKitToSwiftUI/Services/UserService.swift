//
//  UserService.swift
//  CleanArchitectureFromUIKitToSwiftUI
//
//  Created by Jair Ramírez-Gaston on 6/03/26.
//

import Foundation


protocol UserServiceProtocol {
    func getUser() -> String
}

class UserService: UserServiceProtocol {
    
    // MARK: - PROPERTIES
    private let apiClient: APIClientProtocol
    
    // MARK: - DESIGNATED INITIALYZER
    init(apiClient: APIClientProtocol) {
        self.apiClient = apiClient
    }
    // MARK: - METHOD
    func getUser() -> String {
        apiClient.request()
    }
}
