//
//  AppContainer.swift
//  CleanArchitectureFromUIKitToSwiftUI
//
//  Created by Jair Ramírez-Gaston on 6/03/26.
//

import Foundation

final class AppContainer {
    
    // MARK: - PROPERTIE
    private let apiClient: APIClientProtocol
    
    // MARK: - DESIGNATED INITIALIZER
    init() {
        self.apiClient = APIClient()
    }
    
    // MARK: - METHOD
    func makeUserViewController() -> UserViewController {
        let service = UserService(apiClient: apiClient)
        let viewModel = UserViewModel(service: service)
        let viewController = UserViewController(viewModel: viewModel)
        return viewController
    }
}
