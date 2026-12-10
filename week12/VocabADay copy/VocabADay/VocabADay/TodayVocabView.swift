//
//  TodayVocabView.swift
//  VocabADay
//
//  Created by uurdmandakh munkhbayar on 2026.11.11.
//

import SwiftUI
import PhotosUI // photosPicker is here

struct TodayVocabView: View {
    @Environment(VocabDocument.self) var document  // the shared document from VocabADayapp
    var date = Date() // which day this screen shows. Default = today, so TodayVocabView() still works as before. Past Days passes a different one like TodayVocabView(date: someDay)

// I wanna keep it for the old memory (it's my first vocab, so kinda precious). I have a better version now, right below.
//    let word = "Halcyon" // It's hardcoded only for now. I'll fix it later. I promise
//    let meaning = "Peaceful, calm, or tranquil (often used to describe quiet, golden moments of respite)."
    
    var todayWord: Word { document.wordFor(date: date) } // Asks for the vocab associated with this date. asks the document every time the view draws
    
    
    @State private var selectedItem: PhotosPickerItem? // not a picture yet. Just a reference to a photo in the library.
    @State private var showCamera = false
    @State private var showEditor = false
    @StateObject var locationManager = LocationManager() // from 09-Location. Starts the gps when Today opens
    var todayEntry: DayEntry? { document.model.findEntry(date: date) } // today's saved entry, nil = no photo yet
    
    var body: some View {
        // https://developer.apple.com/documentation/swiftui/scrollview
        ScrollView {
            VStack(spacing: 12) { // spacing = gap between each item
                Text(todayWord.word) // lowercase, like a dictionary entry
                    .font(.largeTitle)
                    .bold()
                Text("\(todayWord.partOfSpeech). \(todayWord.pronunciation.sayIt)") // adjective. HAL-see-un
                    .font(.subheadline)
                    .foregroundStyle(.gray)
                Text(todayWord.meaning)
                
                // DisclosureGroup = tap to open, close. Keeps the long story hidden until you want it
                // https://developer.apple.com/documentation/swiftui/disclosuregroup
                DisclosureGroup("Where it comes from") {
                    VStack(alignment: .leading) {
                        Text("\(todayWord.origin.language), \(todayWord.origin.country)").bold()
                        Text(todayWord.origin.story)
                        if let note = todayWord.origin.note { // only shows for the 2 words that have one
                            Text(note).font(.caption).foregroundStyle(.gray)
                        }
                    }
                }
                
                Text("\(todayWord.photoHint)") // what to take a picture of today
                    .font(.footnote)
                    .italic()
                // ask the document for today's picture. nil = no picture yet
                if let image = document.imageFor(date:date) { // asking for an image with today's date from document
                    image
                        .resizable()
                        .scaledToFit() // overlay before .frame, so the text sits on the photo's corner, not the frame's
                        .overlay(alignment: .bottomTrailing) {
                            if let place = todayEntry?.locationText {
                                Text(place)
                                    .font(.caption) // small
                                    .foregroundStyle(.white)
                                    .shadow(color: .black, radius: 2) // readable on bright photos
                                    .padding(8)
                            }
                        }
                        .frame(height: 400)
                } else {
                    Rectangle()
                        .fill(Color.green.opacity(0.15))
                        .frame(height: 400)
                        .overlay {
                            Text("No picture yet")
                                .foregroundStyle(.gray)
                        }
                }
                // where today's photo was taken. Shows nothing if there's no location
                if let location = todayEntry?.location {
                    EntryMap(location: location)
                }
            }
            // ... photo or "No picture yet" rectangle ends here
            .padding() // padding for the VStack inside the scroll view (moved here from the bottom)
        }
    // safeAreaInset = sticks a view to the bottom edge. The ScrollView ends above it
    // https://developer.apple.com/documentation/swiftui/view/safeareainset(edge:alignment:spacing:content:)
        .safeAreaInset(edge: .bottom) {
        // $selectedItem = binding. The picker writes the chosen photo into selectedItem
        HStack {
                Button {
                    showCamera = true
                } label: {
                    Text("Take a picture")
                }
                .disabled(!UIImagePickerController.isSourceTypeAvailable(.camera)) // simulator has no camera, it would crash
                
                Spacer()
                Button {
                    showEditor = true
                } label: {
                    Text("Draw")
                }
                .disabled(document.imageFor(date: date) == nil) // nothing to draw on yet

                Spacer()

                PhotosPicker(selection: $selectedItem, matching: .images) {
                    Text("Add a picture")
                }
                .onChange(of: selectedItem, loadImage) // when selectedItem changes, run loadImage
            }
            .padding()
            .background(.bar) // .bar = the same blurry background as the navigation bar, so text scrolling underneath doesn't show through messily
        }
        .navigationTitle("The day to remember")
        .fullScreenCover(isPresented: $showCamera) {
            CameraPicker { image in
                saveCameraPhoto(image)
            }
            .ignoresSafeArea()
        }
        .fullScreenCover(isPresented: $showEditor) { // covers the whole screen, like the real Camera app
            if let image = document.uiImageFor(date: date) {
                PhotoEditorView(image: image, date: date)
                    .environment(document)
            }
        }
    }

    func loadImage() {
        Task { // allows asynchronous work because loading image from the photo library can take time
            // loadTransferable = give me this photo as raw bytes (Data)
            // await = wait here until the bytes are ready
            guard let data = try? await selectedItem?.loadTransferable(type: Data.self) else { return } // await = Pause this asynchronous task here until the operation finishes. It doesn't freeze the entire app. Other work can continue.
            let location = locationFromPhoto(data: data) // gps stored inside the photo
            document.saveImage(data: data, date: date, word: todayWord.word, location: location) // function in VocabDocument
        }
    }
    func saveCameraPhoto(_ image: UIImage) {
        // UIImage -> Data so it can go in the JSON. 0.8 = good quality, smaller file
        guard let data = image.jpegData(compressionQuality: 0.8) else { return }
        var location: Location? = nil
        if let last = locationManager.lastLocation { // same as locations() in 09-Location ContentView
            location = Location(id: UUID(), latitude: last.coordinate.latitude, longitude: last.coordinate.longitude)
        }
        document.saveImage(data: data, date: date, word: todayWord.word, location: location)
    }
}

#Preview {
    NavigationStack {
        TodayVocabView()
            .environment(VocabDocument())
    }
}
