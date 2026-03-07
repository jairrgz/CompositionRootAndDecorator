//
//  CachingUserServiceDecorator.swift
//  CleanArchitectureFromUIKitToSwiftUI
//
//  Created by Jair Ramírez-Gaston on 6/03/26.
//

import Foundation

final class CachingUserServiceDecorator: UserServiceProtocol {

    // MARK: - PROPERTIES
    private let decoratee: UserServiceProtocol
    private var cache: String?

    // MARK: - DESIGNATED INITIALIZER
    init(decoratee: UserServiceProtocol) {
        self.decoratee = decoratee
    }

    // MARK: - METHOD
    func getUser() -> String {
        if let cached = cache {
            print("[CACHE] Returning cached user")
            return cached
        }
        let result = decoratee.getUser()
        cache = result
        return result
    }
}
