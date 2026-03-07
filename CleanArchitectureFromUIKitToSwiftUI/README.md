#  README

## Showing how is the structure

/*
SceneDelegate
      │
      ▼
AppContainer (Composition Root)
      │
      ▼
AppCoordinator (Navigation)
      │
      ▼
UserViewController
      │
      ▼
UserViewModel
      │
      ▼
UserService
      │
      ▼
APIClient
*/

# Benefits

## 1.Easy test with mock with Preview insight ViewController
## 2.Low coupling, because UserViewController do not Know about UserService
## 3.Scalabe, because you can have differents ViewControllers created since AppContainer


# SOLID principles applied

## Single Responsability (S)
// Coordinator -> Navigation
// ViewController -> UI
// ViewModel -> Logic presentation
// Service -> Business logic
// APIClient -> Networking

## Open/Closed (O)
// You can add CachedUserService, UserService, LoggingUserService for example

## Dependency Inversion (D)
init(service: UserServiceProtocol)
