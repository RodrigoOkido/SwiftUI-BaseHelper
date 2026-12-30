//
//  MapViewModel.swift
//  SwiftUI BaseHelper
//
//  Created by Rodrigo Okido on 17/10/22.
//

import Foundation
import SwiftUI
import MapKit
import CoreLocation

@Observable
class MapViewModel: BaseViewModel {
    
    // MARK: - Private Properties
    private let locationManager: CLLocationManager
    
    // MARK: - Public Properties
    var isLocationDenied: Bool
    var isTrackingUser: Bool
    var position: MapCameraPosition
    
    // MARK: - Computed Properties
    static var defaultMapLocation: MKCoordinateRegion {
        MKCoordinateRegion(center: CLLocationCoordinate2D(latitude: 51.5,
                                                          longitude: -0.12),
                           span: MKCoordinateSpan(latitudeDelta: 0.2,
                                                  longitudeDelta: 0.2))
    }
    
    // MARK: - Initializer
    init(isLocationDenied: Bool = false,
         isTrackingUser: Bool = false,
         locationManager: CLLocationManager = CLLocationManager()) {
        self.isLocationDenied = isLocationDenied
        self.isTrackingUser = isTrackingUser
        self.position = .region(Self.defaultMapLocation)
        self.locationManager = locationManager
        super.init()
        // Must be set before asking for permission, otherwise the answer is never received.
        locationManager.delegate = self
    }
}

// MARK: - Public Methods
extension MapViewModel {

    /// Called when the user changes the location toggle.
    func updateUserTracking() {
        guard isTrackingUser else {
            position = .region(Self.defaultMapLocation)
            return
        }
        checkUserAuthorizationStatus()
    }
}

// MARK: - Private Methods
private extension MapViewModel {

    func checkUserAuthorizationStatus() {
        switch locationManager.authorizationStatus {
        case .notDetermined:
            locationManager.requestWhenInUseAuthorization()
        case .denied, .restricted:
            isTrackingUser = false
            isLocationDenied = true
        case .authorizedAlways, .authorizedWhenInUse:
            position = .userLocation(fallback: .region(Self.defaultMapLocation))
        @unknown default:
            break
        }
    }
}

// MARK: - Map Delegate
extension MapViewModel: CLLocationManagerDelegate {
    
    func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        // Also called when the manager is created, before the user asks for the location.
        guard isTrackingUser else { return }
        checkUserAuthorizationStatus()
    }
}
