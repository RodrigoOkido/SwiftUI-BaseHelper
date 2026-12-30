//
//  MapViewModelTests.swift
//  SwiftUI BaseHelperTests
//
//  Created by Rodrigo Okido on 29/12/26.
//

import CoreLocation
import Testing
@testable import SwiftUI_BaseHelper

@Suite("MapViewModel unit tests")
struct MapViewModelTests {

    @Test("Follows the user when authorized and goes back when turned off")
    func test_updateUserTracking_WhenAuthorized_ShouldFollowUser() {
        let viewModel = MapViewModel(locationManager: LocationManagerStub(status: .authorizedWhenInUse))

        viewModel.isTrackingUser = true
        viewModel.updateUserTracking()
        #expect(viewModel.position.followsUserLocation)

        viewModel.isTrackingUser = false
        viewModel.updateUserTracking()
        #expect(!viewModel.position.followsUserLocation)
    }

    @Test("Turns the toggle off and warns when the permission is denied")
    func test_updateUserTracking_WhenDenied_ShouldWarnUser() {
        let viewModel = MapViewModel(locationManager: LocationManagerStub(status: .denied))

        viewModel.isTrackingUser = true
        viewModel.updateUserTracking()

        #expect(viewModel.isLocationDenied)
        #expect(!viewModel.isTrackingUser)
    }

    @Test("Asks for permission only when turned on, and follows after it's granted")
    func test_updateUserTracking_WhenNotDetermined_ShouldAskAndThenFollow() {
        let manager = LocationManagerStub(status: .notDetermined)
        let viewModel = MapViewModel(locationManager: manager)
        #expect(manager.permissionRequests == 0)

        viewModel.isTrackingUser = true
        viewModel.updateUserTracking()
        #expect(manager.permissionRequests == 1)

        manager.status = .authorizedWhenInUse
        viewModel.locationManagerDidChangeAuthorization(manager)
        #expect(viewModel.position.followsUserLocation)
    }
}

// MARK: - Mocks
// Only used from the main actor by the tests above.
nonisolated private final class LocationManagerStub: CLLocationManager {

    nonisolated(unsafe) var status: CLAuthorizationStatus
    nonisolated(unsafe) var permissionRequests = 0

    init(status: CLAuthorizationStatus) {
        self.status = status
        super.init()
    }

    override var authorizationStatus: CLAuthorizationStatus { status }

    override func requestWhenInUseAuthorization() {
        permissionRequests += 1
    }
}
