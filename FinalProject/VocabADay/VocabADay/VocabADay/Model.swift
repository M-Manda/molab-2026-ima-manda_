//
//  Model.swift
//  VocabADay
//
//  Created by uurdmandakh munkhbayar on 2026.11.11.
// MARK: - VocabModel

import SwiftUI
import Foundation

struct VocabModel: Codable {
    var items: [DayEntry] = [] // declaring a variable named items that stores array of DayEntry objects
    
    mutating func addItem(item: DayEntry) {
        items.append(item)
    }
    
    mutating func updateItem(item: DayEntry) {
        if let index = findIndex(item.id) { // find the object with same id
            items[index] = item // update to the new version
        }
    }
    
    func findIndex(_ id: UUID) -> Int? {
        return items.firstIndex { item in item.id == id}
    } // Give me a UUID. Search through items array. Find the first item whose ID matches that UUID. Return its index. If no matching item exists, return nil.
    
    // Finds the entry for a given day. Nil if there isn't one
    func findEntry(date: Date) -> DayEntry? {
        return items.first { item in Calendar.current.isDate(item.date, inSameDayAs: date) }
    }
    
}

//  Created by uurdmandakh munkhbayar on 2026.11.11.
// MARK: - DayEntry

struct DayEntry: Identifiable, Codable {
    var id = UUID()
    var date = Date() // creates a value holding the exact moment the code runs
    var word: String = "" // the vocab word for that day
    var imageFile: String? = nil // 2026-11-13.jpg
    var filteredFile: String? = nil // 2026-11-13-edited.jpg, nil = not edited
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

//  Created by uurdmandakh munkhbayar on 2026.11.11.
// MARK: - VocabModelJSON

// Connects VocabModel to SaveLoadJSON.swift
extension VocabModel { // extension = allows you to add new functionality to an existing type without changing its original declaration
    
    // saves VocabModel -> saveJSON -> vocab.json
    func saveAsJSON(fileName: String) {
        do {
            try saveJSON(fileName: fileName, val: self) // self = this whole VocabModel
        } catch  {
            print("saveAsJSON error", error)
        }
    }
    
    // loads vocab.json -> loadJSON -> VocabModel
    init(JSONfileName fileName: String) {
        self.init() // start empty (items = []). This calls another initializer of VocabModel to initialize the instanse.
        do {
            self = try loadJSON(VocabModel.self, fileName: fileName) // replace with the saved data if the file exists
        } catch { // if file doesn't exist
            print("no saved file yet", error)
        }
    }
}

//  Created by uurdmandakh munkhbayar on 2026.11.29.
// MARK: - Word

struct WordList: Codable {
    var version: Int
    var categories: [String]
    var words: [Word]
}

// One word inside words
struct Word: Codable, Identifiable { // Identifiable because it already has an id 1 to 90. Useful later for the vocab test
    var id: Int
    var word: String
    var partOfSpeech: String
    var category: String // light, mood, animals, city, nature, color
    var colorHex: String? // only the 18 color words have this, so optional. nil for the rest
    var pronunciation: Pronunciation
    var meaning: String
    var origin: Origin
    var photoHint: String // idea for what to photograph today
}

// Pronunciation
struct Pronunciation: Codable {
    var ipa: String // pronunciation string
    var sayIt: String // HAL-see-un
}

// origin
struct Origin: Codable {
    var language: String
    var country: String
    var story: String
    var note: String? // only 2 words (sonder, loaf) have a note
}
