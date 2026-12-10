//
//  Location.swift
//  VocabADay
//
//  Created by uurdmandakh munkhbayar on 2026.11.29.
//

import Foundation
import CoreLocation

// from molab-itp/09-Location ContentView.swift
// Doubles because CLLocationCoordinate2D isn't Codable, can't go in the JSON
struct Location: Identifiable, Codable, Equatable {
    let id: UUID
    let latitude: Double
    let longitude: Double
    var coordinate: CLLocationCoordinate2D { // computed, built from the Doubles, not saved
        CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
    }
}
