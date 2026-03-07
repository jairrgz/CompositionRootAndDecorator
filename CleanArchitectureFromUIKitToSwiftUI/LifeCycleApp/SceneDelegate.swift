//
//  SceneDelegate.swift
//  CleanArchitectureFromUIKitToSwiftUI
//
//  Created by Jair Ramírez-Gaston on 6/03/26.
//

import UIKit

class SceneDelegate: UIResponder, UIWindowSceneDelegate {

    // MARK: - PROPERTIE
    
    var window: UIWindow?
    let container = AppContainer()

    // MARK: - METHOD
    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
        guard let windowsScene = (scene as? UIWindowScene) else { return }
        let window = UIWindow(windowScene: windowsScene)
        let navigationController = UINavigationController()
        let appContainer = AppContainer()
        let coordinator = AppCoordinator(navigationController: navigationController, container: appContainer)
        coordinator.start()
        window.rootViewController = navigationController
        window.makeKeyAndVisible()
        self.window = window
    }
}

