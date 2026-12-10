//
//  TodayVocabView.swift
//  VocabADay
//
//  Created by uurdmandakh munkhbayar on 2026.11.11.
//

import SwiftUI
import PhotosUI // photosPicker is here
import AVFoundation // Apple's framework for audio and video. It ha the speaking voice, the recorder and the player.
import Combine // ObservableObject and @Published live here. It's for the recorder


struct DayView: View {
    @Environment(VocabDocument.self) var document  // the shared document from VocabADayapp
    var date = Date() // which day this screen shows. The calendar's Edit button passes the selected day.

// I wanna keep it for the old memory (it's my first vocab, so kinda precious). I have a better version now, right below.
//    let word = "Halcyon" // It's hardcoded only for now. I'll fix it later. I promise
//    let meaning = "Peaceful, calm, or tranquil (often used to describe quiet, golden moments of respite)."
    
    var dayWord: Word { document.wordFor(date: date) } // Asks for the vocab associated with this date. asks the document every time the view draws
    
    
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
                WordHeader(word: dayWord) // word, pronunciation, meaning, where it comes from
                VoiceRow(date: date, canRecord: true) // record + > play

                Text("\(dayWord.photoHint)") // what to take a picture of today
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

// MARK: - Sound

// play through the loudspeaker, even when the phone's silent switch is on. By default iOS mutes app sounds on silent, so hear would seem broken
func useSpeaker() {
    try? AVAudioSession.sharedInstance().setCategory(.playback)
    try? AVAudioSession.sharedInstance().setActive(true)
}

// MARK: - WordHeader

// the word part at the top. Shared by DayView and CalendarView
struct WordHeader: View {
    let word: Word
    @State private var synthesizer = AVSpeechSynthesizer() // kept in @State, or it gets thrown away mid-word and goes silent

    var body: some View {
        VStack(spacing: 12) {
            HStack {
                Text(word.word) // lowercase, like a dictionary entry
                    .font(.largeTitle)
                    .bold()
                Button {
                    say(word.word)
                } label: {
                    Image(systemName: "speaker.wave.2.fill") // hear
                        .font(.title2)
                }
            }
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
    // text-to-speech: Apple's built-in voice says the word
    // https://developer.apple.com/documentation/avfaudio/avspeechsynthesizer
    func say(_ text: String) {
        useSpeaker()
        let utterance = AVSpeechUtterance(string: text) // what to say
        // all American English voices installed on this phone
        let voices = AVSpeechSynthesisVoice.speechVoices().filter { voice in voice.language == "en-US" }
        // best one available: premium, then enhanced, then the basic default
        utterance.voice = voices.first { voice in voice.quality == .premium }
            ?? voices.first { voice in voice.quality == .enhanced }
            ?? AVSpeechSynthesisVoice(language: "en-US")
//        utterance.voice = AVSpeechSynthesisVoice(language: "en-US") // American English voice
        utterance.rate = 0.4 // 0 = slowest, 0.5 = normal, 1 = fastest. A bit slower so you hear each sound
        synthesizer.speak(utterance)
    }
}

// MARK: - Recorder

// based on Recorder.swift from molab-itp/10-SpeakUp (Paul Hudson), without the transcribing part
class Recorder: ObservableObject {
    @Published var isRecording = false
    @Published var errorMessage = ""
    private var audioRecorder: AVAudioRecorder? // kept here, or it would stop as soon as start() ends

    func start(fileName: String) async {
        // ask for the microphone the first time
        // the sample uses AVAudioSession.requestRecordPermission, which is deprecated since iOS 17
        guard await AVAudioApplication.requestRecordPermission() else {
            errorMessage = "Allow the microphone in Settings to record."
            return
        }
        // same settings as the sample: .m4a file, 44100 samples per second, cd quality, 1 channel (mono)
        let settings: [String: Any] = [
            AVFormatIDKey: kAudioFormatMPEG4AAC,
            AVSampleRateKey: 44100,
            AVNumberOfChannelsKey: 1
        ]
        do {
            let session = AVAudioSession.sharedInstance()
            // record + play. .defaultToSpeaker = play out loud, not quietly through the ear speaker for calls
            try session.setCategory(.playAndRecord, options: .defaultToSpeaker)
            try session.setActive(true)
            let url = try documentPath(fileName: fileName) // my function from SaveLoadJSON
            audioRecorder = try AVAudioRecorder(url: url, settings: settings) // same file name = replaces the old recording
            audioRecorder?.record()
            isRecording = true
            errorMessage = ""
        } catch {
            errorMessage = "Couldn't start recording: \(error.localizedDescription)"
        }
    }

    func stop() {
        audioRecorder?.stop() // finishes writing the .m4a file
        isRecording = false
    }
}

// MARK: - VoiceRow

// record (day view only) + > play my recording (day view and calendar)
// playing is based on PlaybackView.swift from molab-itp/10-SpeakUp
struct VoiceRow: View {
    @Environment(VocabDocument.self) var document
    let date: Date
    var canRecord = false // true on the day view, false on the calendar (play only)

    @StateObject private var recorder = Recorder()
    @State private var player: AVAudioPlayer? // kept here, or it stops right away (same as the sample)

    var recordingFile: String? { document.model.findEntry(date: date)?.recordingFile } // nil = no recording that day

    var body: some View {
        if canRecord || recordingFile != nil { // calendar with no recording: show nothing
            VStack(alignment: .leading) {
                HStack {
                    if canRecord {
                        if recorder.isRecording {
                            Button {
                                recorder.stop()
                                document.saveRecording(date: date) // remember that this day has a recording
                            } label: {
                                Label("Stop", systemImage: "stop.circle.fill")
                            }
                            .tint(.red)
                        } else {
                            Button {
                                Task { await recorder.start(fileName: document.recordingName(for: date)) }
                            } label: {
                                Label("Record yourself", systemImage: "mic.circle")
                            }
                        }
                    }
                    Spacer()
                    if let recordingFile, !recorder.isRecording { // no playing while recording
                        Button {
                            play(recordingFile)
                        } label: {
                            Label("My recording", systemImage: "play.circle")
                        }
                    }
                }
                if !recorder.errorMessage.isEmpty {
                    Text(recorder.errorMessage)
                        .font(.caption)
                        .foregroundStyle(.red)
                }
            }
        }
    }

    func play(_ file: String) {
        do {
            useSpeaker()
            let url = try documentPath(fileName: file) // the sample uses URL.documentsDirectory, same folder
            player = try AVAudioPlayer(contentsOf: url)
            player?.play()
        } catch {
            print("play error", error)
        }
    }
}

#Preview {
    NavigationStack {
        DayView()
            .environment(VocabDocument())
    }
}
