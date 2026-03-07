//
//  LoggingUserServiceDecorator.swift
//  CleanArchitectureFromUIKitToSwiftUI
//
//  Created by Jair Ramírez-Gaston on 6/03/26.
//

import Foundation

final class LoggUserServiceDecorator: UserServiceProtocol {

    // MARK: - PROPERTIES
    private let decoratee: UserServiceProtocol

    // MARK: - DESIGNATED INITIALIZER
    init(decoratee: UserServiceProtocol) {
        self.decoratee = decoratee
    }

    // MARK: - METHOD
    func getUser() -> String {
        print("[LOG] getUser() called")
        let result = decoratee.getUser()
        print("[LOG] getUser() returned: \(result)")
        return result
    }
}
