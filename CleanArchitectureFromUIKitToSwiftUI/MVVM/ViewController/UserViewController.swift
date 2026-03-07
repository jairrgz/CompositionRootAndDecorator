//
//  UserViewController.swift
//  CleanArchitectureFromUIKitToSwiftUI
//
//  Created by Jair Ramírez-Gaston on 6/03/26.
//

import UIKit

final class UserViewController: UIViewController {

    // MARK: - PROPERTIES
    
    private let viewModel: UserViewModel
    private let label = UILabel()
    private let button = UIButton(type: .system)

    // MARK: - DESINATED INITIALIZER
    init(viewModel: UserViewModel) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .lightGray
        setupUI()
    }

    private func setupUI() {
        setupConfigurationViews()
        activateConstrains()
    }
    
    private func setupConfigurationViews() {
        label.translatesAutoresizingMaskIntoConstraints = false
        button.translatesAutoresizingMaskIntoConstraints = false
        button.setTitle("Load User", for: .normal)
        button.addTarget(self, action: #selector(loadUser), for: .touchUpInside)
        view.addSubview(label)
        view.addSubview(button)
    }
    
    private func activateConstrains() {
        NSLayoutConstraint.activate([
            label.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            label.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            button.topAnchor.constraint(equalTo: label.bottomAnchor, constant: 20),
            button.centerXAnchor.constraint(equalTo: view.centerXAnchor)
        ])
    }

    @objc private func loadUser() {
        let user = viewModel.loadUser()
        label.text = user
    }
}

// MARK: - PREVIEW
import SwiftUI

final class UserServiceMock: UserServiceProtocol {
    func getUser() -> String {
        "Jair Ramirez-Gaston Zuloeta"
    }
}

#Preview {
    let service = UserServiceMock()
    let viewModel = UserViewModel(service: service)
    UserViewController(viewModel: viewModel)
}

