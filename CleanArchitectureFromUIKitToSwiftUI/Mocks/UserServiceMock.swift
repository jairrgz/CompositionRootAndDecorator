//
//  UserServiceMock.swift
//  CleanArchitectureFromUIKitToSwiftUI
//
//  Created by Jair Ramírez-Gaston on 6/03/26.
//

import Foundation

final class UserServiceMock: UserServiceProtocol {
    func getUser() -> String {
        "Jair Ramirez-Gaston Zuloeta"
    }
}
