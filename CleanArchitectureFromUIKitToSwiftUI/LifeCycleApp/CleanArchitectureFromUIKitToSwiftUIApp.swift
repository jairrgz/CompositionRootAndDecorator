//
//  AppDelegate.swift
//  CleanArchitectureFromUIKitToSwiftUI
//
//  Created by Jair Ramírez-Gaston on 6/03/26.
//

import SwiftUI

@main
struct CleanArchitectureFromUIKitToSwiftUIApp: App {

    private let container = AppContainer()

    var body: some Scene {
        WindowGroup {
            container.makeUserView()
        }
    }
}
