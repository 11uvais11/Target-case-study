import Combine

protocol RoutableViewModel {
    associatedtype RouteType
    var routePublisher: AnyPublisher<RouteType, Never> { get }
}
