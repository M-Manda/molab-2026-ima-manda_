//
//  VocabDocument.swift
//  VocabADay
//
//  Created by uurdmandakh munkhbayar on 2026.11.11.
//

// changes the model and save4s after every change

import SwiftUI
import MapKit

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
    
    // makes sence only when entry already exists
    func saveShowTime(_ showTime: Bool, date: Date) { // _ showTime means no label when calling
        if var entry = model.findEntry(date: date) {
            entry.showTime = showTime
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
