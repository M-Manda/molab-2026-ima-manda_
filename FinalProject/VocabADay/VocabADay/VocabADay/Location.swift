//
//  Location.swift
//  VocabADay
//
//  Created by uurdmandakh munkhbayar on 2026.11.29.
// MARK: - Location

import Foundation
import CoreLocation
import MapKit
import Combine // ObservableObject and @Published live here
import ImageIO // reads metadata inside photo files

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

//  Created by uurdmandakh munkhbayar on 2026.11.29.
// MARK: - LocationManager

// from molab-itp/09-Location  LocationManager.swift

class LocationManager: NSObject, ObservableObject, CLLocationManagerDelegate {

    private let locationManager = CLLocationManager()
    @Published var locationStatus: CLAuthorizationStatus? // permission state, for the console print
    @Published var lastLocation: CLLocation?              // newest location. Camera photos use this

    override init() {
        super.init()
        locationManager.delegate = self
        locationManager.desiredAccuracy = kCLLocationAccuracyBest
        locationManager.requestWhenInUseAuthorization() // permission popup the first time
        locationManager.startUpdatingLocation()
    }

    // turns the permission state into readable text for the console
    var statusString: String {
        guard let status = locationStatus else {
            return "unknown"
        }
        switch status {
        case .notDetermined: return "notDetermined"
        case .authorizedWhenInUse: return "authorizedWhenInUse"
        case .authorizedAlways: return "authorizedAlways"
        case .restricted: return "restricted"
        case .denied: return "denied"
        default: return "unknown"
        }
    }

    func locationManager(_ manager: CLLocationManager, didChangeAuthorization status: CLAuthorizationStatus) {
        locationStatus = status
        print("locationManager didChangeAuthorization", statusString)
    }

    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        guard let location = locations.last else { return }
        lastLocation = location
        print("locationManager didUpdateLocations", location)
    }
}
//  Created by uurdmandakh munkhbayar on 2026.11.30.
// MARK: - PhotoLocation

// photo bytes -> where it was taken. nil if the photo has no gps. turns out screenshots doesn't have any gps
func locationFromPhoto(data: Data) -> Location? {
    guard let source = CGImageSourceCreateWithData(data as CFData, nil) else { return nil } // open the bytes as an image file
    guard let properties = CGImageSourceCopyPropertiesAtIndex(source, 0, nil) as? [String: Any] else { return nil } // all metadata
    print("photo has GPS:", properties[kCGImagePropertyGPSDictionary as String] != nil)
    guard let gps = properties[kCGImagePropertyGPSDictionary as String] as? [String: Any] else { return nil } // the gps part

    guard var latitude = gps[kCGImagePropertyGPSLatitude as String] as? Double,
          var longitude = gps[kCGImagePropertyGPSLongitude as String] as? Double else { return nil }

    // exif stores positive numbers + a letter. Location uses minus for south and west
    // keeping S and W so that we can still track them even when they turn +
    if gps[kCGImagePropertyGPSLatitudeRef as String] as? String == "S" { latitude = -latitude }
    if gps[kCGImagePropertyGPSLongitudeRef as String] as? String == "W" { longitude = -longitude }

    return Location(id: UUID(), latitude: latitude, longitude: longitude)
}

// photo bytes -> when it was taken. nil if the photo doesn't say
func timeFromPhoto(data: Data) -> Date? {
    guard let source = CGImageSourceCreateWithData(data as CFData, nil) else { return nil }
    guard let properties = CGImageSourceCopyPropertiesAtIndex(source, 0, nil) as? [String: Any] else { return nil }
    guard let exif = properties[kCGImagePropertyExifDictionary as String] as? [String: Any] else { return nil } // the camera info part (GPS was a different part)
    guard let text = exif[kCGImagePropertyExifDateTimeOriginal as String] as? String else { return nil } // "2026:12:10 15:42:07"

    let formatter = DateFormatter()
    formatter.locale = Locale(identifier: "en_US_POSIX") // read the numbers exactly as written, whatever language the phone is in
    formatter.dateFormat = "yyyy:MM:dd HH:mm:ss" // EXIF uses colons in the date too, not dashes
    return formatter.date(from: text)
}

// MARK: - 10 m rule

// extension = adds a function to VocabDocument from this file, like extension VocabModel in Model.swift
extension VocabDocument {
    // the most recent day I took a photo within 10 m of this location
    // nil = a new place, or the photo has no location (always allowed)
    func earlierVisit(near location: Location?) -> Date? {
        guard let location else { return nil } // no location: allowed
        let here = CLLocation(latitude: location.latitude, longitude: location.longitude)
        var lastVisit: Date? = nil
        for entry in model.items {
            for photo in entry.photos {
                guard let old = photo.location else { continue } // that photo has no location: skip it
                let there = CLLocation(latitude: old.latitude, longitude: old.longitude)
                if here.distance(from: there) <= 10 { // distance(from:) = meters between two points on Earth
                    lastVisit = max(lastVisit ?? entry.date, entry.date) // keep the most recent visit
                }
            }
        }
        return lastVisit
    }
}
