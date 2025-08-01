🛍️ Target Deals App (iOS Case Study)

This is an iOS application developed as part of the Target Case Study to transform a basic proof-of-concept into a production-ready app. The app displays a list of current deals available at Target, supports navigation to item detail views, and integrates with Target’s public deals API.

Features

Deals List (UIKit): A clean, responsive deals list built using UITableView, matching Target’s design mockups in terms of spacing, fonts, and layout.
Item Detail Page (SwiftUI): Displays product details using a clean SwiftUI interface with seamless data passing and state updates.
Real API Integration:
List: https://api.target.com/mobile_case_study_deals/v1/deals
Detail: https://api.target.com/mobile_case_study_deals/v1/deals/{productId}

#Modern Architecture:
MVVM + Coordinator Pattern
Combine for reactive bindings
SOLID principles, protocol-oriented

#Resilient Networking Layer:
Decoupled service layer
Circuit breaker support
Custom error types & graceful error handling

#Unit Tests:
ViewModels, Networking, and Routing
XCTest + Combine expectations
Scalable & Adaptive UI:
Reusable UI components
Support for all screen sizes
Tech Stack

#Layer	Tech Used
-UI			UIKit (Deals List), SwiftUI (Detail)
-Architecture		MVVM + Combine + Coordinator
-Networking		URLSession + Codable + CircuitBreaker
-State Handling		Combine @Published, PassthroughSubject
-Testing		XCTest, Combine, Mocks for Services & ViewModels
-Dependency Mgmt	Swift Package Manager (SPM)

#How to Run
Clone this repo
Open the .xcodeproj or .xcworkspace
Make sure your scheme is set to TargetDealsApp
Run the app on any iPhone simulator
Boom — you’ll see live Target deals!
Testing

To run the unit tests:

Cmd + U
Covered modules:

DealListViewModel
DealDetailViewModel
CartViewModel
DealService
NetworkService (mocked)
Routing logic
API Reference

#List Endpoint:
GET /deals
→ Returns DealResponse containing [Deal]
Detail Endpoint:
GET /deals/{productId}
→ Returns DealDetail
Both responses are decoded using Swift Codable.

#Engineering Values

Value	Approach Taken
Clean Code	Layered folder structure, protocol-oriented ViewModels
Modern UI Patterns	UIKit + SwiftUI, reusable view configs
Networking Design	Service abstraction + circuit breaker fallback
Error Handling	LoadableState, APIError, retry logic
Testability	90%+ unit test coverage, mock-driven
Reusability	Shared UI components, base protocols
Screen Support	Auto Layout + SwiftUI modifiers for all sizes

#Why This Architecture?

This app is built to scale. Features can be added as separate modules. Coordinators allow feature isolation. Combine makes state handling declarative. Protocols ensure flexibility & testability. We follow SOLID principles because we expect this app to grow with business needs.


Built with ❤️ by Uvais
For Target iOS Engineering Team

