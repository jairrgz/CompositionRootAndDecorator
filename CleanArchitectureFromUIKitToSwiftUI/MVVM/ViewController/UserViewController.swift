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
#Preview {
    let service = UserServiceMock()
    let cache = MockCachingUserServiceDecorator(decoratee: service)
    let logg = MockLoggUserServiceDecorator(decoratee: cache)
    let viewModel = UserViewModel(service: logg)
    UserView(viewModel: viewModel)
}
