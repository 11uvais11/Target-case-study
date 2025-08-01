import Foundation
import Combine

enum LoadableState<T> {
    case idle
    case loading
    case loaded(T)
    case empty
    case failed(Error)
}

protocol LoadableViewModel: ObservableObject {
    associatedtype StateType
    var state: LoadableState<StateType> { get set }
    var statePublisher: AnyPublisher<LoadableState<StateType>, Never> { get }
}
