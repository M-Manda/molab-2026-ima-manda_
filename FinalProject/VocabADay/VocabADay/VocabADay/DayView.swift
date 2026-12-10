//
//  TodayVocabView.swift
//  VocabADay
//
//  Created by uurdmandakh munkhbayar on 2026.11.11.
//

import SwiftUI
import PhotosUI // photosPicker is here

struct DayView: View {
    @Environment(VocabDocument.self) var document  // the shared document from VocabADayapp
    var date = Date() // which day this screen shows. The calendar's Edit button passes the selected day.

// I wanna keep it for the old memory (it's my first vocab, so kinda precious). I have a better version now, right below.
//    let word = "Halcyon" // It's hardcoded only for now. I'll fix it later. I promise
//    let meaning = "Peaceful, calm, or tranquil (often used to describe quiet, golden moments of respite)."
    
    var dayWrod: Word { document.wordFor(date: date) } // Asks for the vocab associated with this date. asks the document every time the view draws
    
    
    @State private var selectedItem: PhotosPickerItem? // not a picture yet. Just a reference to a photo in the library.
    @State private var showCamera = false
    @State private var cameraPhoto: NewPhoto? // photo from the camera, waiting for the camera to close
    @State private var newPhoto: NewPhoto? // not nil = the drawing editor is open for this photo
    @State private var note = "" // what's in the note box
    @FocusState private var noteFocused: Bool // true while the keyboard is up for the note
    @StateObject var locationManager = LocationManager() // from 09-Location. Starts the gps when this screen opens
    var dayEntry: DayEntry? { document.model.findEntry(date: date) } // this day's saved entry, nil = nothing yet

    var body: some View {
        // https://developer.apple.com/documentation/swiftui/scrollview
        ScrollView {
            VStack(spacing: 12) { // spacing = gap between each item
                WordHeader(word: todayWord) // word, pronunciation, meaning, where it comes from

                Text("\(dayWrod.photoHint)") // what to take a picture of today
                    .font(.footnote)
                    .italic()

                // the day's photos. Swipe if there's more than one
                if let entry = dayEntry, !entry.photos.isEmpty {
                    PhotoSwiper(photos: entry.photos, onDelete: { photo in
                        document.deletePhoto(photo, date: date)
                    })
                } else {
                    Rectangle()
                        .fill(Color.green.opacity(0.15))
                        .frame(height: 400)
                        .overlay {
                            Text("No picture yet")
                                .foregroundStyle(.gray)
                        }
                }

                // pins for all of this day's photos. Shows nothing if none has a location
                DayMap(photos: dayEntry?.photos ?? [])

                // note for the whole day
                TextField("Write about today...", text: $note, axis: .vertical) // .vertical = grows to more lines as you type
                    .lineLimit(3...6) // at least 3 lines tall, scrolls inside after 6
                    .textFieldStyle(.roundedBorder)
                    .focused($noteFocused) // lets the Done button close the keyboard
                    .onChange(of: note) { document.saveNote(note, date: date) } // save on every letter
            }
            .padding() // padding for the VStack inside the scroll view
        }
        .scrollDismissesKeyboard(.interactively) // drag down to hide the keyboard, like Messages
        .onAppear { note = dayEntry?.note ?? "" } // load the saved note when the screen opens
        .toolbar {
            ToolbarItemGroup(placement: .keyboard) { // a bar right above the keyboard
                Spacer() // push Done to the right
                Button("Done") { noteFocused = false } // not focused = keyboard goes away
            }
        }
        // safeAreaInset = sticks a view to the bottom edge. The ScrollView ends above it
        // https://developer.apple.com/documentation/swiftui/view/safeareainset(edge:alignment:spacing:content:)
        .safeAreaInset(edge: .bottom) {
            HStack {
                Button {
                    showCamera = true
                } label: {
                    Text("Take a picture")
                }
                .disabled(!UIImagePickerController.isSourceTypeAvailable(.camera)) // simulator has no camera, it would crash

                Spacer()

                // $selectedItem = binding. The picker writes the chosen photo into selectedItem
                PhotosPicker(selection: $selectedItem, matching: .images) {
                    Text("Add a picture")
                }
                .onChange(of: selectedItem, loadImage) // when selectedItem changes, run loadImage
            }
            .padding()
            .background(.bar) // the same blurry background as the navigation bar
        }
        .navigationTitle(date.formatted(.dateTime.month(.abbreviated).day())) // Dec 10
        // onDismiss runs after the camera has fully closed. Two full screens can't open at the same time,
        // so the editor waits until now
        .fullScreenCover(isPresented: $showCamera, onDismiss: {
            newPhoto = cameraPhoto
            cameraPhoto = nil
        }) {
            CameraPicker { image in
                cameraPhotoTaken(image)
            }
            .ignoresSafeArea()
        }
        // item: opens when newPhoto is not nil, and sets it back to nil when it closes
        .fullScreenCover(item: $newPhoto) { photo in
            PhotoEditorView(image: photo.image, onDone: { finished in
                document.addPhoto(image: finished, date: date, time: photo.time, location: photo.location)
            })
        }
    }

    // library photo -> editor
    func loadImage() {
        Task { // loading from the photo library can take time
            guard let data = try? await selectedItem?.loadTransferable(type: Data.self), // the photo's bytes
                  let image = UIImage(data: data) else { return }
            newPhoto = NewPhoto(image: image,
                                time: timeFromPhoto(data: data), // original time stored in the photo
                                location: locationFromPhoto(data: data)) // gps stored in the photo
            selectedItem = nil // so picking the same photo again still counts as a change
        }
    }

    // camera photo -> waits in cameraPhoto until the camera closes
    func cameraPhotoTaken(_ image: UIImage) {
        var location: Location? = nil
        if let last = locationManager.lastLocation { // same as locations() in 09-Location ContentView
            location = Location(id: UUID(), latitude: last.coordinate.latitude, longitude: last.coordinate.longitude)
        }
        cameraPhoto = NewPhoto(image: image, time: Date(), location: location) // Date() = right now, when the shutter was pressed
    }
}

// a photo that's been taken or picked but not saved yet. Waits for the drawing editor
struct NewPhoto: Identifiable { // Identifiable so fullScreenCover(item:) can use it
    let id = UUID()
    let image: UIImage
    let time: Date?
    let location: Location?
}

// MARK: - PhotoSwiper

// swipe left and right through a day's photos, dots underneath, like an Instagram post. TabView + .page style: https://developer.apple.com/documentation/swiftui/pagetabviewstyle
// confirmationDialog: https://developer.apple.com/documentation/swiftui/view/confirmationdialog(_:ispresented:titlevisibility:actions:)
struct PhotoSwiper: View {
    @Environment(VocabDocument.self) var document
    let photos: [Photo]
    var onDelete: ((Photo) -> Void)? = nil // nil = no X (calendar). The day view passes what to do on delete

    @State private var photoToDelete: Photo? // which photo's X was pressed
    @State private var showDeleteQuestion = false

    var body: some View {
        TabView {
            ForEach(photos) { photo in
                if let image = document.image(file: photo.file) {
                    image
                        .resizable()
                        .scaledToFit()
                        // place + time, bottom right. On the photo itself, not the whole page
                        .overlay(alignment: .bottomTrailing) {
                            VStack(alignment: .trailing) {
                                if let place = photo.locationText { Text(place) }
                                if let time = photo.timeText { Text(time) } // 23:59
                            }
                            .font(.caption)
                            .foregroundStyle(.white)
                            .shadow(color: .black, radius: 2) // readable on bright photos
                            .padding(8)
                        }
                        // X, top right. Only if onDelete was given
                        .overlay(alignment: .topTrailing) {
                            if onDelete != nil {
                                Button {
                                    photoToDelete = photo
                                    showDeleteQuestion = true
                                } label: {
                                    Image(systemName: "xmark.circle.fill")
                                        .font(.title2)
                                        .foregroundStyle(.white)
                                        .shadow(color: .black, radius: 2)
                                }
                                .padding(8)
                            }
                        }
                }
            }
        }
        .tabViewStyle(.page) // swipeable pages. The dots show up by themselves when there's more than 1 photo
        .indexViewStyle(.page(backgroundDisplayMode: .always)) // grey pill behind the dots, so they show on white photos too
        .frame(height: 400)
        // slides up from the bottom, like deleting in the Photos app. Cancel is added automatically
        .confirmationDialog("Delete this photo?", isPresented: $showDeleteQuestion, titleVisibility: .visible) {
            Button("Delete Photo", role: .destructive) { // .destructive = red
                if let photoToDelete {
                    onDelete?(photoToDelete) // ?() = only call it if it isn't nil
                }
            }
        }
    }
}

// MARK: - WordHeader

// the word part at the top. Shared by DayView and CalendarView
struct WordHeader: View {
    let word: Word

    var body: some View {
        VStack(spacing: 12) {
            Text(word.word) // lowercase, like a dictionary entry
                .font(.largeTitle)
                .bold()
            Text("\(word.partOfSpeech). \(word.pronunciation.sayIt)") // adjective. HAL-see-un
                .font(.subheadline)
                .foregroundStyle(.gray)
            Text(word.meaning)

            // DisclosureGroup = tap to open, close. Keeps the long story hidden until you want it
            // https://developer.apple.com/documentation/swiftui/disclosuregroup
            DisclosureGroup("Where it comes from") {
                VStack(alignment: .leading) {
                    Text("\(word.origin.language), \(word.origin.country)").bold()
                    Text(word.origin.story)
                    if let note = word.origin.note { // only shows for the 2 words that have one
                        Text(note).font(.caption).foregroundStyle(.gray)
                    }
                }
            }
        }
    }
}

#Preview {
    NavigationStack {
        DayView()
            .environment(VocabDocument())
    }
}
