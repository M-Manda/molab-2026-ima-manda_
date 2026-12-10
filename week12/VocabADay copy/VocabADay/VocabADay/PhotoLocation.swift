//
//  PhotoLocation.swift
//  VocabADay
//
//  Created by uurdmandakh munkhbayar on 2026.11.30.
//

import Foundation
import ImageIO // reads metadata inside photo files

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
