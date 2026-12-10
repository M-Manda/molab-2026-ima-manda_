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
    
    func saveImage(data: Data, date: Date, word: String, location: Location?) {
        let name = fileName(for: date) + ".jpg"
        saveImageFile(data: data, fileName: name) // the photo goes to its own file
        if var entry = model.findEntry(date: date) { // if this day already has an entry, replace its photo
            entry.imageFile = name
            entry.filteredFile = nil // old filter no longer matches the new photo
            entry.date = date // update the time stamp
            entry.location = location // nil if the new photo has no location
            entry.placeName = nil // the old name belonged to the old photo
            updateItem(item: entry)
        } else { // if there is no entry for this day yet, make a new one
            let entry = DayEntry(date: date, word: word, imageFile: name, location: location)
            addItem(item: entry)
        }
        if let location { // only look up a name if there is a location
            Task { await savePlaceName(location: location, date: date) } // in the background, saving doesn't wait
        }
    }
    
    // makes sence only when entry already exists
    func saveFilteredImage(data: Data, date: Date) {
        if var entry = model.findEntry(date: date) {
            let name = fileName(for: date) + "-edited.jpg"
            saveImageFile(data: data, fileName: name)
            entry.filteredFile = name
            updateItem(item: entry)
        }
    }
    
    // Get a picture back out
    func uiImageFor(date: Date) -> UIImage? {
        guard let entry = model.findEntry(date: date) else { return nil } // guard = make sure this exists. If it doesn't leave the function now
        guard let name = entry.filteredFile ?? entry.imageFile else { return nil } // edited one if it exists, else original
        guard let data = loadImageFile(fileName: name) else {return nil} // read the file
        return UIImage(data: data)
    }
    
    func imageFor(date: Date) -> Image? {
        guard let uiImage = uiImageFor(date: date) else { return nil }
        return Image(uiImage: uiImage)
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
    // coordinates -> "Shanghai, China". Needs internet, so it runs after the photo is saved
    // MKReverseGeocodingRequest is from WWDC25 "Go further with MapKit"
    func savePlaceName(location: Location, date: Date) async {
        let clLocation = CLLocation(latitude: location.latitude, longitude: location.longitude) // the request wants a CLLocation
        guard let request = MKReverseGeocodingRequest(location: clLocation) else { return }
        do {
            let mapItems = try await request.mapItems // ask apple naps what's at this spot
            if var entry = model.findEntry(date: date) {
                entry.placeName = mapItems.first?.addressRepresentations?.cityWithContext // city
                updateItem(item: entry) // saves the json again with the name
            }
        } catch {
            print("place name error", error) // offline, locationText shows the numbers instead
        }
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
