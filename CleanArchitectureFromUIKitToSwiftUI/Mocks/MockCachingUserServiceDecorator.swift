//
//  MockCachingUserServiceDecorator.swift
//  CleanArchitectureFromUIKitToSwiftUI
//
//  Created by Jair Ramírez-Gaston on 6/03/26.
//

import Foundation

final class MockCachingUserServiceDecorator: UserServiceProtocol {
    private let decoratee: UserServiceProtocol
    private var cachedUser: String?
    
    init(decoratee: UserServiceProtocol) {
        self.decoratee = decoratee
    }
    
    func getUser() -> String {
        if let cached = cachedUser {
            print("MOCK [CACHE] Returning cached user")
            return cached
        }
        let result = decoratee.getUser()
        cachedUser = result
        return result
    }
    
}
