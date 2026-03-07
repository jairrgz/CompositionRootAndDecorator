//
//  AppCoordinator.swift
//  CleanArchitectureFromUIKitToSwiftUI
//
//  Created by Jair Ramírez-Gaston on 6/03/26.
//

import UIKit

final class AppCoordinator {
    
    // MARK: - PROPERTIES
    private let navigationController: UINavigationController
    private let container: AppContainer
    
    // MARK: - DESIGNATED INITIALIZER
    init(navigationController: UINavigationController, container: AppContainer) {
        self.navigationController = navigationController
        self.container = container
    }
    
    // MARK: - METHOD
    func start() {
        let userVC = container.makeUserViewController()
        navigationController.pushViewController(userVC, animated: true)
    }
}
