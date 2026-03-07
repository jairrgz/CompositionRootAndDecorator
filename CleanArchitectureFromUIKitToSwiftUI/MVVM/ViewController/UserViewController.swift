//
//  UserView.swift
//  CleanArchitectureFromUIKitToSwiftUI
//
//  Created by Jair Ramírez-Gaston on 6/03/26.
//

import SwiftUI

struct UserView: View {

    // MARK: - PROPERTIES
    @State private var viewModel: UserViewModel

    // MARK: - DESIGNATED INITIALIZER
    init(viewModel: UserViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    // MARK: - BODY
    var body: some View {
        VStack(spacing: 20) {
            Text(viewModel.userName)
                .font(.headline)
            Button("Load User") {
                viewModel.loadUser()
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(.lightGray))
    }
}

// MARK: - PREVIEW

// MOCKS
private final class UserServiceMock: UserServiceProtocol {
    func getUser() -> String {
        "Jair Ramirez-Gaston Zuloeta"
    }
}

private final class MockLoggUserServiceDecorator: UserServiceProtocol {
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

private final class MockCachingUserServiceDecorator: UserServiceProtocol {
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

#Preview {
    let service = UserServiceMock()
    let cache = MockCachingUserServiceDecorator(decoratee: service)
    let logg = MockLoggUserServiceDecorator(decoratee: cache)
    let viewModel = UserViewModel(service: logg)
    UserView(viewModel: viewModel)
}
