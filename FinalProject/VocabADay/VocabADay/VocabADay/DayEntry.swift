//
//  DayEntry.swift
//  VocabADay
//
//  Created by uurdmandakh munkhbayar on 2026.11.11.
//

import Foundation

struct DayEntry: Identifiable, Codable {
    var id = UUID()
    var date = Date() // creates a value holding the exact moment the code runs
    var word: String = "" // the vocab word for that day
    var imageFile: String? = nil // 2026-11-13.jpg
    var filteredFile: String? = nil // 2026-11-13-edited.jpg, nil = not edited
    var showTime: Bool = true
    var location: Location? = nil // where the photo was taken (Location.swift). nil = no location
    var placeName: String? = nil // "Shanghai, China". Looked up after saving (needs internet)

        // text for the photo's corner, the name if we have it, otherwise the numbers
    var locationText: String? {
        if let placeName { return placeName }
        if let location {
            return String(format: "%.4f, %.4f", location.latitude, location.longitude) // 09-Location uses "%+.6f"
        }
        return nil
        // 1 latitude = 111000m, so 0.0001 latitutde is 11.1m. I think that's precise enough
    }
}
