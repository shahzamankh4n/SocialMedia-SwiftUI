//
//  LocationManager.swift
//  SocialMediaDemo
//
//  Created by Shahzaman Khan on 27/10/25.
//

import SwiftUI
import CoreLocation


// -----------------------------
// 1) Simple Location Manager
// -----------------------------

import Foundation
import CoreLocation

class LocationManager: NSObject, ObservableObject, CLLocationManagerDelegate {
    private let manager = CLLocationManager()
    
    @Published var userLocation: CLLocationCoordinate2D? = nil
    @Published var userAddress: String = "Unknown Location"
    
    override init() {
        super.init()
        manager.delegate = self
        manager.desiredAccuracy = kCLLocationAccuracyBest
        manager.requestWhenInUseAuthorization() // 🔐 permission
        manager.startUpdatingLocation()
    }
    
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        guard let location = locations.last else { return }
        userLocation = location.coordinate
        getAddress(from: location)
    }
    
    func getAddress(from location: CLLocation) {
        let geocoder = CLGeocoder()
        geocoder.reverseGeocodeLocation(location) { [weak self] places, error in
            if let place = places?.first {
                var address = ""
                if let locality = place.locality { address += locality }
                if let country = place.country { address += ", \(country)" }
                DispatchQueue.main.async {
                    self?.userAddress = address
                }
            }
        }
    }
}
