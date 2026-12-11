# Vocab a Day

**One new word every day. Go outside, find something that fits it, and take a photo.**

Vocab a Day is my final project for Mobile Lab (molab-itp, content-2026-ima). Learning a word from a list doesn't stick, but a photo you chose yourself does. Every day the app gives you a new word, and you go out and find something that fits it. Each photo keeps where and when it was taken, so over time your words build up into a calendar and a map of where you learned them.

For native English speakers who want a bigger vocabulary, and a reason to walk around and explore.

AI use is documented separately in [AI_USAGE.md](AI_USAGE.md), with the full conversation log in [ClaudQandA.md](ClaudQandA.md).

---

## Features

| Feature | What it does |
|---|---|
| **Calendar home screen** | Opens on today. Each day shows its first photo. Today is outlined, the selected day is tinted, and future days are greyed out. |
| **Daily word** | 90 words (light, mood, animals, city, nature, color) with part of speech, pronunciation, meaning, a photo hint, and "More information" (an example sentence and the word's origin). |
| **Day view (Edit)** | Add photos for today or any past day since Nov 1. Write a note for the day. |
| **Photos** | Take one with the camera or pick one from the library. The PaperKit drawing editor opens right away. Several photos per day, swiped like an Instagram post. The X asks before deleting. |
| **Place and time** | Each photo shows where (e.g. "Shanghai, China") and when (e.g. 15:42) it was taken, in its bottom-right corner. |
| **Maps** | A small map under each day's photos, and a big map with a thumbnail of every photo where it was taken. |
| **10 m rule** | Taking a photo within 10 m of an earlier one shows "Ah, visiting your favorite place again…". You can still upload anyway. |
| **Pronunciation** |  Recording plays a real person saying the word (86 of 90 words), with Apple's voice for the rest. Record lets you record yourself, and play it back on the day view and the calendar. |
| **Vocab test** | Shows a word, and you pick the photo you took for it out of up to 4. Right answers glow green and wrong ones red (the glow is from my week 6 Simon Says). Wrong answers show the meaning. |
| **Dino** | My week 2 ASCII Dino Game runs at the bottom of the calendar and the day view. |

---

## How to build and run

**You need:**
- A Mac with **Xcode 27** (the project was built with it)
- An iPhone with **iOS 26.6 or later**. The app uses PaperKit and `MKReverseGeocodingRequest`, which are new in iOS 26.
- No accounts, API keys or packages. Everything ships inside the app.

**Steps:**
1. Clone the repo:
   ```
   git clone https://github.com/M-Manda/molab-2026-ima-manda_.git
   ```
2. Open `FinalProject/VocabADay/VocabADay/VocabADay.xcodeproj` in Xcode.
3. Select the **VocabADay** target › **Signing & Capabilities** and choose **your own Team**. If Xcode complains about the bundle identifier, change it to something unique, for example `com.yourname.VocabADay`.
4. Choose your iPhone (or a simulator) at the top and press **⌘R**.
5. When the app asks, allow **Location**, **Camera** and **Microphone**.

**Simulator notes:**
- The simulator has **no camera**, so "Take a picture" is disabled there. Use "Add a picture" instead. Some of the simulator's sample photos have locations.
- To give the simulator a location: **Simulator › Features › Location › Custom Location…**
- Recording uses your Mac's microphone.

---

## How to test it (for another person)

Start fresh: if an older version of the app is on the phone, delete it first.

1. **Calendar:** the app opens on today, with today outlined. Tomorrow and later are greyed out and can't be tapped. **<** stops at November 2026.
2. **Word:** tap recording to hear the word. Tap **More information** to see the example sentence and origin.
3. **Add photos:** tap **Edit** › **Take a picture** or **Add a picture**. The drawing editor opens. Draw something (or not) and tap **Done**.
4. **Several photos:** add a second photo. Swipe between them, and check that each shows its place and time in the corner.
5. **Delete:** tap the **X** on a photo › **Delete Photo**.
6. **Map:** the small map under the photos should show a pin for each photo. The map icon (top right of the calendar) shows all photos.
7. **10 m rule:** add the **same library photo twice**. The second time, a popup should say "Ah, visiting your favorite place again". Try both buttons.
8. **Note and recording:** type a note, then **Record yourself** › **Stop** › **My recording**. Go back, and the calendar shows the note and a play button.
9. **Past days:** tap an earlier day on the calendar › **Edit** › add a photo. It should appear on that day, not today.
10. **Test:** with photos on at least 2 days, tap **Test** (top left). Pick a photo: right glows green, wrong glows red and shows the meaning.

---

## How it's built

| File | What's in it |
|---|---|
| `VocabADayApp.swift` | The app. Opens `CalendarView` in a `NavigationStack`. |
| `Model.swift` | Saved data: `DayEntry` (word, `photos: [Photo]`, note, recording), `Photo` (file, time, location, place name), `Word` and the types for `words.json`. |
| `VocabDocument.swift` | Saving and loading: `vocab.json` with Codable, one `.jpg` per photo (`2026-12-10-1.jpg`), `wordFor(date:)`, the place-name lookup, `loadBundleJSON`. |
| `CalendarView.swift` | The home screen: month grid, selected day (read-only), Edit button. |
| `DayView.swift` | The editable day view, plus shared pieces: `WordHeader`, `PhotoSwiper`, `VoiceRow`, `Recorder`, `DinoView`. |
| `Location.swift` | `Location` struct and `LocationManager` (from 09-Location), reading GPS and time from photos (EXIF), and the 10 m rule. |
| `MapView.swift` | `DayMap`, `AllEntriesMapView`, and `regionToFit` (zooms so all pins fit). |
| `PhotoTools.swift` | Camera (`UIImagePickerController`) and the PaperKit drawing editor. |
| `VocabTest.swift` | The vocab test. |
| `words.json` | The 90 words. |
| `Pronunciations/` | 86 recordings, `word-<id>.mp3`. |

**Outside the app:** `download_pronunciations.py` (downloads the recordings from Wikimedia Commons), `CREDITS.txt` and `credits.json` (author and license for every recording).

### Known warnings
Xcode shows a few **yellow deprecation warnings**: `Map(coordinateRegion:)`, `MapMarker`, `MapAnnotation` and `locationManager(_:didChangeAuthorization:)`. They come from the 09-Location class sample, which is written in the 2022 style. They still work. The newer replacements are `Map { Marker(...) }` and `Annotation` (WWDC23 "Meet MapKit for SwiftUI").

---

## Sources

**Class samples (molab-itp)**
- [06-ImageEditDemoJSON](https://github.com/molab-itp/06-ImageEditDemoJSON): saving and loading JSON (`VocabDocument.swift`)
- [09-Location](https://github.com/molab-itp/09-Location): `LocationManager`, the `Location` struct, `Map(coordinateRegion:annotationItems:)` with `MapMarker` (`Location.swift`, `MapView.swift`)
- [10-SpeakUp](https://github.com/molab-itp/10-SpeakUp): `Recorder.swift` and `PlaybackView.swift`, based on Paul Hudson's code (`Recorder`, `VoiceRow` in `DayView.swift`)

**My own earlier homework**
- Week 2 Dino Game ([DinoGame playground page](https://github.com/M-Manda/molab-2026-ima-manda_/blob/18e89a023dc304a3244798ec24e182bf13a05681/week2/MyPlaygroundWeek02.playground/Pages/DinoGame.xcplaygroundpage/Contents.swift)): `DinoView`
- Week 6 Simon Says (`SimonCircle`): the green and red glow in the vocab test
- Weeks 7–8: photo picker, camera and PaperKit drawing

**Apple**
- WWDC25 *Meet PaperKit*: the drawing editor
- WWDC25 *Go further with MapKit*: `MKReverseGeocodingRequest` (place names)
- SwiftUI tutorial *Building Lists and Navigation* (Landmarks app): `load()`, the model for `loadBundleJSON`
- Documentation: [ScrollView](https://developer.apple.com/documentation/swiftui/scrollview), [safeAreaInset](https://developer.apple.com/documentation/swiftui/view/safeareainset(edge:alignment:spacing:content:)), [PageTabViewStyle](https://developer.apple.com/documentation/swiftui/pagetabviewstyle), [confirmationDialog](https://developer.apple.com/documentation/swiftui/view/confirmationdialog(_:ispresented:titlevisibility:actions:)), [alert](https://developer.apple.com/documentation/swiftui/view/alert(_:ispresented:actions:message:)), [DisclosureGroup](https://developer.apple.com/documentation/swiftui/disclosuregroup), [AVSpeechSynthesizer](https://developer.apple.com/documentation/avfaudio/avspeechsynthesizer), ImageIO (`CGImageSourceCopyPropertiesAtIndex`, `kCGImagePropertyGPSDictionary`, `kCGImagePropertyExifDictionary`)

**Hacking with Swift**
- [LazyVGrid](https://www.hackingwithswift.com/quick-start/swiftui/how-to-position-views-in-a-grid-using-lazyvgrid-and-lazyhgrid) (calendar grid) and [DatePicker](https://www.hackingwithswift.com/quick-start/swiftui/how-to-create-a-date-picker-and-read-values-from-it)

**Content**
- **Pronunciation recordings:** 86 recordings from **Wikimedia Commons** (Wiktionary and Lingua Libre), each under its own Creative Commons license. Author and license for every file are listed in [CREDITS.txt](CREDITS.txt).
- **Words, meanings, origin stories and example sentences:** written with Claude (AI), then checked by me. See [AI_USAGE.md](AI_USAGE.md).

**AI**
- Claude (Anthropic). How I used it is described in [AI_USAGE.md](AI_USAGE.md).

---

## Lessons learned

- **Design the data first.** Switching from one photo per day to an array of photos meant changing every screen and starting my saved data over.
- **New saved fields should be optional.** A missing key breaks `Codable` decoding for non-optional properties, even if they have a default value, so the whole file fails to load.
- **File names must be unique.** Naming photos by counting them would overwrite files after a delete. `lastPhotoNumber` only goes up.
- **Each file needs its own imports.** `ObservableObject` needs `import Combine` in every file that uses it.
- **Class samples age.** The 09-Location code is from 2022 and shows deprecation warnings since iOS 17. It still works, but newer APIs exist.
- **Real-world data is messy.** Some photos have no GPS, city GPS is only accurate to about 5–20 m, a dictionary site's audio links were broken (404), and Wikimedia rate-limited my script (429).
- **Where a file lives matters.** My mp3s were one folder above the app folder, so they never made it into the app.
- **Small shared views keep screens in sync.** `WordHeader`, `PhotoSwiper` and `VoiceRow` are used on both the calendar and the day view, so a change shows up on both.

## Next steps

- Save small **thumbnails**, so the calendar, map and test don't load full-size photos
- Switch to the **newer MapKit API** to remove the deprecation warnings
- A **notification** when you walk past a place where you took a photo
- A **Home Screen widget** that shows today's word
- **Check pronunciation** with speech recognition (`SFSpeechRecognizer`, the part of 10-SpeakUp I skipped)
- Record the **4 missing words** myself (sonder, murmuration, viridian, saudade)
- The words in **traditional Mongolian script**
- **Sharing** entries with friends (Firebase, dropped for now)
