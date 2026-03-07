//
//  MockLoggUserServiceDecorator.swift
//  CleanArchitectureFromUIKitToSwiftUI
//
//  Created by Jair Ramírez-Gaston on 6/03/26.
//

import Foundation

final class MockLoggUserServiceDecorator: UserServiceProtocol {
    private let decoratee: UserServiceProtocol
    
    init(decoratee: UserServiceProtocol) {
        self.decoratee = decoratee
    }
    
    func getUser() -> String {
        print("MOCK [LOG] getUser() called")
        let result = decoratee.getUser()
        print("MOCK [LOG] getUser() returned: \(result)")
        return result
    }
}
