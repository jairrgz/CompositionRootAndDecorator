//
//  UserViewModel.swift
//  CleanArchitectureFromUIKitToSwiftUI
//
//  Created by Jair Ramírez-Gaston on 6/03/26.
//

import Observation

@Observable
final class UserViewModel {

    // MARK: - PROPERTIES
    private(set) var userName: String = ""
    private let service: UserServiceProtocol

    // MARK: - DESIGNATED INITIALIZER

    init(service: UserServiceProtocol) {
        self.service = service
    }

    // MARK: - METHOD
    func loadUser() {
        userName = service.getUser()
    }
}
