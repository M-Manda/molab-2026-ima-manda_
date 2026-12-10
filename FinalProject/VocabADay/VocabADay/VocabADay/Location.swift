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
  @Published var locationStatus: CLAuthorizationStatus?
  @Published var lastLocation: CLLocation?
  @Published var region:MKCoordinateRegion
  @Published var delta: Double
  var regionInited = false
  
  override init() {
    delta = 0.001
    region = MKCoordinateRegion()
    super.init()
    locationManager.delegate = self
    locationManager.desiredAccuracy = kCLLocationAccuracyBest
    locationManager.requestWhenInUseAuthorization()
    locationManager.startUpdatingLocation()
  }
  
  var userLatitude: String {
    return "\(lastLocation?.coordinate.latitude ?? 0)"
  }
  
  var userLongitude: String {
    return "\(lastLocation?.coordinate.longitude ?? 0)"
  }

  var centerLatitude: String {
    return String(format: "%+.6f", region.center.latitude)
    // return "\(region.center.latitude)"
  }
  
  var centerLongitude: String {
    return String(format: "%+.6f", region.center.longitude)
    // return "\(region.center.longitude)"
  }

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
    // let delta = 0.005
    if !regionInited {
      regionInited = true
      centerUserLocation()
    }
    print("locationManager didUpdateLocations", location)
  }
  
  func centerUserLocation() {
    let lat = lastLocation?.coordinate.latitude ?? 0
    let long = lastLocation?.coordinate.longitude ?? 0
    let loc = CLLocationCoordinate2D(latitude: lat, longitude: long)
    region = MKCoordinateRegion(center: loc, span: MKCoordinateSpan(latitudeDelta: delta, longitudeDelta: delta))
  }
}

//  Created by uurdmandakh munkhbayar on 2026.11.30.
// MARK: - PhotoLocation

// photo bytes -> where it was taken. nil if the photo has no gps. turns out screenshots doesn't have any gps
func locationFromPhoto(data: Data) -> Location? {
    guard let source = CGImageSourceCreateWithData(data as CFData, nil) else { return nil } // open the bytes as an image file
    guard let properties = CGImageSourceCopyPropertiesAtIndex(source, 0, nil) as? [String: Any] else { return nil } // all metadata
    guard let gps = properties[kCGImagePropertyGPSDictionary as String] as? [String: Any] else { return nil } // the gps part

    guard var latitude = gps[kCGImagePropertyGPSLatitude as String] as? Double,
          var longitude = gps[kCGImagePropertyGPSLongitude as String] as? Double else { return nil }

    // exif stores positive numbers + a letter. Location uses minus for south and west
    // keeping S and W so that we can still track them even when they turn +
    if gps[kCGImagePropertyGPSLatitudeRef as String] as? String == "S" { latitude = -latitude }
    if gps[kCGImagePropertyGPSLongitudeRef as String] as? String == "W" { longitude = -longitude }

    return Location(id: UUID(), latitude: latitude, longitude: longitude)
}
