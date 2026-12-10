//
//  VocabDocument.swift
//  VocabADay
//
//  Created by uurdmandakh munkhbayar on 2026.11.11.
// MARK: - VocabDocument

// changes the model and save4s after every change

import SwiftUI
import MapKit
import Foundation

@Observable // it makes SwiftUI watch the class properties. When model changes, any view that read model redraws automatically.
class VocabDocument { // struct gets copied and drifts appart. class is shared so all views can see the same data.
    var model: VocabModel // model changes
    let saveFileName = "vocab.json" // never changes
    var words: [Word] = [] // the 90 words from words.json
    let startDate = DateComponents(calendar: .current, year: 2026, month: 11, day: 1).date! // day 0 = first word crepuscular
    
    
    // app starts -> VocabDocument.init -> VocabModel(JSONfileName:) -> loadJSON -> reads vocab.json
//    init() {
//        model = VocabModel(JSONfileName: saveFileName) // It is the initializer in VocabModelJSON.swift. It calls loadJSON. If the files exists, get saved entries back.
//    }
    
    init() {
        model = VocabModel(JSONfileName: saveFileName)
        do {
            let wordList = try loadBundleJSON(WordList.self, fileName: "words.json") // decode the whole file
            words = wordList.words // keep only the array of words
        } catch { // words.json ships with the app, so if it doesn't load it's my bug, not the user's. Crash right away with the reason. Landmarks does the same with fatalError.
            fatalError("Couldn't load words.json: \(error)")
        }
    }
    
    func saveModel() {
        model.saveAsJSON(fileName: saveFileName)
    }
    
    func addItem(item: DayEntry) {
        model.addItem(item: item) // change the data
        saveModel() // save it
    }
    
    func updateItem(item: DayEntry) {
        model.updateItem(item: item)
        saveModel()
    }
    
    // that day's entry, or a new empty one if the day has nothing yet (not saved until saveEntry)
    func entryFor(date: Date) -> DayEntry {
        model.findEntry(date: date) ?? DayEntry(date: date, word: wordFor(date: date).word) // ?? = if nil, use this instead
    }

    // add it if it's new, update it if it already exists
    func saveEntry(_ entry: DayEntry) {
        if model.findIndex(entry.id) != nil {
            updateItem(item: entry)
        } else {
            addItem(item: entry)
        }
    }

    // a finished photo (drawing included) -> its own .jpg + a Photo in that day's entry
    func addPhoto(image: UIImage, date: Date, time: Date?, location: Location?) {
        guard let data = image.jpegData(compressionQuality: 0.8) else { return } // UIImage -> jpg bytes. 0.8 = good quality, smaller file
        var entry = entryFor(date: date)
        entry.lastPhotoNumber += 1 // first photo: 0 + 1 = 1
        let name = fileName(for: date) + "-\(entry.lastPhotoNumber).jpg" // 2026-12-10-1.jpg
        saveImageFile(data: data, fileName: name)
        let photo = Photo(file: name, time: time, location: location)
        entry.photos.append(photo) // goes at the end, so the swiper shows photos in the order you added them
        saveEntry(entry)
        if let location { // look up the place name in the background
            Task { await savePlaceName(location: location, photoID: photo.id, date: date) }
        }
    }

    // X button: delete the file and take the photo out of the day
    func deletePhoto(_ photo: Photo, date: Date) {
        guard var entry = model.findEntry(date: date) else { return }
        remove(fileName: photo.file) // the function I kept in SaveLoadJSON for this
        entry.photos.removeAll { item in item.id == photo.id }
        saveEntry(entry)
    }

    // called on every letter typed
    func saveNote(_ note: String, date: Date) {
        if model.findEntry(date: date) == nil && note.isEmpty { return } // nothing typed, nothing saved yet: don't make an empty entry
        var entry = entryFor(date: date)
        entry.note = note
        saveEntry(entry)
    }
    
    // one recording per day. Recording again writes over the same file
    func recordingName(for date: Date) -> String {
        fileName(for: date) + "-voice.m4a" // 2026-12-10-voice.m4a
    }

    // after Stop: remember that this day has a recording
    func saveRecording(date: Date) {
        var entry = entryFor(date: date) // the day, or a new one if it has nothing yet
        entry.recordingFile = recordingName(for: date)
        saveEntry(entry)
    }

    // one photo file -> Image
    func image(file: String) -> Image? {
        guard let data = loadImageFile(fileName: file), let uiImage = UIImage(data: data) else { return nil }
        return Image(uiImage: uiImage)
    }

    // the day's FIRST photo, for the calendar squares
    func imageFor(date: Date) -> Image? {
        guard let first = model.findEntry(date: date)?.photos.first else { return nil }
        return image(file: first.file)
    }

    // coordinates -> "Shanghai, China". Needs internet, so it runs after the photo is saved
    // MKReverseGeocodingRequest is from WWDC25 "Go further with MapKit"
    func savePlaceName(location: Location, photoID: UUID, date: Date) async {
        let clLocation = CLLocation(latitude: location.latitude, longitude: location.longitude) // the request wants a CLLocation
        guard let request = MKReverseGeocodingRequest(location: clLocation) else { return }
        do {
            let mapItems = try await request.mapItems // ask Apple Maps what's at this spot
            // find the photo again by its id: while we waited, another photo may have been added (or this one deleted)
            if var entry = model.findEntry(date: date),
               let index = entry.photos.firstIndex(where: { item in item.id == photoID }) {
                entry.photos[index].placeName = mapItems.first?.addressRepresentations?.cityWithContext
                saveEntry(entry)
            }
        } catch {
            print("place name error", error) // offline, locationText shows the numbers instead
        }
    }
    
    func fileName(for date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd" // mm = minutes, so it must be capital
        return formatter.string(from: date)
    }
    
    // Which word belongs to this date. Same date -> always the same word
    func wordFor(date: Date) -> Word {
        let calendar = Calendar.current
        // startOfDay = midnight
        let dayNumber = calendar.dateComponents([.day],
                                                from: calendar.startOfDay(for: startDate),
                                                to: calendar.startOfDay(for: date)).day! // days between start and this date
        let index = ((dayNumber % words.count) + words.count) % words.count // wrap around the list. Works for negative numbers too
        return words[index]
    }
}

//  Created by uurdmandakh munkhbayar on 2026.11.11.
// MARK: - SaveLoadJSON

// this file is heavily inspired by 06-ImageEditDemoJSON

// Convert my swift value (a VocabModel) into JSON bytes = encoding
// Write those bytes to a file on the phone.
// Reading bytes from the file, and converting them back to VocabModel = decoding

// File needs a location
func documentPath(fileName: String) throws -> URL { // throws = function can trhow an error while executing
    let directory = try FileManager.default.url( // directory will store the URL of the Document directory
        for: .documentDirectory, // specifies which directory I want
        in: .userDomainMask, // specifies where to look for that directory. Here it refers to the app's user level document directory, not a shared document folder accessible to every app.
        appropriateFor: nil,
        create: false) // specifies whether FileManager should create the directory if it doesn't exist. Here it doesn't create it. Just locates it.
    return directory.appendingPathComponent(fileName) // /Docuemnts/ + calendar.json = /Documents/calendar.json It constructs final URL
}

// swift data -> jsonEncoder -> json data -> saved in documents
func saveJSON<T: Encodable>(fileName: String, val: T) throws { // T =  generic type paramenter, val: T = the actual swift data you want to save
    let filePath = try documentPath(fileName: fileName) // where
    let encoder = JSONEncoder() // make a converter. It converst swift objects into json compatible data
    encoder.outputFormatting = .prettyPrinted // controls how the json is formatted. Basically makes it pretty to look at
    let jsonDATA = try encoder.encode(val) // turning swift value to json bytes. Uses the converter to convert data
    try jsonDATA.write(to: filePath) // writes bytes to file
    print("saved to", filePath.path)
}

// Load. Decodes json to swift
func loadJSON<T: Decodable>(_ type: T.Type, fileName: String) throws -> T { // pass the type itself. Function returns a value of that type.
    let filePath = try documentPath(fileName: fileName) // where
    let jsonData = try Data(contentsOf: filePath) // file -> bytes
    let decoder = JSONDecoder() // make a converter
    return try decoder.decode(type, from: jsonData) // bytes -> swift value
}


func remove(fileName: String) {
    do {
        let filePath = try documentPath(fileName: fileName)
        try FileManager.default.removeItem(at: filePath)
    } catch {
        print("remove error", error)
    }
}

// photo bytes -> file in document. files are in .jpg
func saveImageFile(data: Data, fileName: String) {
    do {
        let filePath = try documentPath(fileName: fileName)
        try data.write(to: filePath)
    } catch {
        print("saveImageFile error", error)
    }
}

// file in Document -> photo bytes. nil if the file isn't there
func loadImageFile(fileName: String) -> Data? {
    guard let filePath = try? documentPath(fileName: fileName) else {return nil}
    return try? Data(contentsOf: filePath)
}

// Load a json file that ships inside the app read-only, for example, words.json
// based on load() in ModelData.swift from Apple's SwiftUI tutorial "Building Lists and Navigation" (the Landmarks app)
// https://developer.apple.com/tutorials/swiftui/building-lists-and-navigation
func loadBundleJSON<T: Decodable>(_ type: T.Type, fileName: String) throws -> T {
    // Bundle.main = the app package. url(forResource:) finds a file inside it. nil if it's not there
    guard let filePath = Bundle.main.url(forResource: fileName, withExtension: nil) else {
        throw CocoaError(.fileNoSuchFile) // same kind of error Data(contentsOf:) throws for a missing file
    }
    let jsonData = try Data(contentsOf: filePath) // file -> bytes
    let decoder = JSONDecoder()
    return try decoder.decode(type, from: jsonData) // bytes -> swift value
}
