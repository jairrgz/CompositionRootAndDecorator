//
//  UserViewModel.swift
//  CleanArchitectureFromUIKitToSwiftUI
//
//  Created by Jair Ramírez-Gaston on 6/03/26.
//

final class UserViewModel {
    
    private let service: UserServiceProtocol
    
    init(service: UserServiceProtocol) {
        self.service = service
    }
    
    func loadUser() -> String {
        service.getUser()
    }
}
