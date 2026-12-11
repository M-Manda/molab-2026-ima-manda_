# Questions I asked from AI

> **Summary.** This is my full log of using Claude (Anthropic) for my Mobile Lab final project, Vocab a Day. Sections 1–10 are shorter questions: brainstorming the word categories, making and expanding `words.json`, reverse geocoding, map region math, and fixing Xcode errors. "Final project: Vocab a Day" is the main build, in order: a new word every day, location and maps (built on the 09-Location class sample), past days, planning and cleanup, multiple photos per day, the calendar as home screen, pronunciation (10-SpeakUp, Wikimedia recordings), example sentences, the 10 m rule, the vocab test (with my Simon Says glow), and the dino (my week 2 game) and app icon. I asked for small steps with a comment on every line and typed the code myself, and each question notes which source I told it to use. How I used AI, what it made vs. what I made are in [AI_USAGE.md](AI_USAGE.md).


## 1. Brainstorming word types

**Me:** For my daily vocab app, I want people to go out and explore, take pictures and have fun doing it. What types of words do you think I can use? Let's brainstorm together.

**Claude:**

The best words for this are ones a person can **find, frame, or perform** in the real world. Then the photo is evidence of understanding, not just a snapshot.

1. **Concrete but uncommon nouns** (a scavenger hunt): *lintel, bollard, finial, gutter, awning, cornice, lichen, moss, sapling, culvert, trellis, spire*. It's satisfying to realize "oh, *that's* what that's called" and then go find one.
2. **Texture and pattern adjectives** (look closely): *weathered, gnarled, corrugated, mottled, lattice, rippled, frayed, gleaming, translucent, dappled*. There's no single right answer, and comparing interpretations is half the fun.
3. **Light and atmosphere** (go at the right time): *silhouette, dusk, haze, glint, shadow, reflection, overcast, golden hour*. These push people out at different times of day.
4. **Feeling and mood words** (more abstract and creative): *solitude, nostalgia, serene, bustling, forlorn, whimsical, cozy*. Good for "challenge days" or weekends.
5. **Spatial and relational words** (frame the shot): *juxtaposition, symmetry, converge, nestled, towering, tangled, adjacent, perched*.
6. **Action verbs** (capture a moment): *sprawl, cascade, bloom, flutter, dangle, perch, drift*.
7. **Local or bilingual words**: pair words with translations, or add place-specific words (e.g. *alleyway*, *lane house* in Shanghai).

**Mechanics ideas:**
- **Difficulty tiers**: concrete nouns are easy, textures are medium, moods and abstract words are hard.
- **"Same word, different views"**: show everyone's photo for the day's word.
- **Step bonus**: harder words unlock after a step goal.
- **Rarity**: weather-dependent words (*rainbow*, *frost*) as rare bonus words.

Avoid words that are hard to photograph without people in them (*argument*, *gossip*) or that might lead people to photograph strangers.

---

## 2. Narrowing down the categories

**Me:** Users can speak English, mostly native speakers, but want to expand their vocab. I like light and atmosphere, feelings and mood words, and maybe some animals or parts of the city or nature that are easy to find.

**Claude:**

For native speakers, the sweet spot is words they've seen in books but don't really use, paired with things they can find on an ordinary walk.

**Light and atmosphere**
- **Crepuscular**: relating to twilight (dawn or dusk)
- **Gloaming**: the soft light after sunset
- **Chiaroscuro**: strong contrast between light and dark
- **Luminous**: giving off or full of light
- **Diffuse**: spread out and soft, not concentrated
- **Penumbra**: the fuzzy, partly shaded edge of a shadow
- **Iridescent**: showing shifting rainbow colors
- **Gossamer**: very light and thin, like a spiderweb
- **Murky**: dark and hard to see through
- **Sepulchral**: gloomy and tomb-like
- **Halation**: the glow or halo around a bright light
- **Petrichor**: the smell after rain

**Feelings and mood**
- **Wistful**: gently longing or sad
- **Melancholy**: a deep, thoughtful sadness
- **Serene**: calm and peaceful
- **Desolate**: empty and bleak
- **Ebullient**: cheerful and full of energy
- **Halcyon**: idyllically happy and calm
- **Liminal**: in between, transitional
- **Ephemeral**: lasting a very short time
- **Forlorn**: lonely and abandoned-looking
- **Convivial**: friendly and lively
- **Hygge**: cozy contentment (Danish)
- **Sonder**: the feeling that every stranger has a life as full as yours

**Animals and their features**
- **Plumage**, **Murmuration**, **Corvid**, **Feral**, **Scurry**, **Preening**, **Avian**, **Gossamer / Arachnid**, **Brindle**, **Loafing** (a cat sitting like a loaf of bread)

**City**
- **Façade**, **Bollard**, **Cornice**, **Palimpsest**, **Patina**, **Thoroughfare**, **Arcade**, **Verdigris**, **Flâneur**

**Nature**
- **Lichen**, **Canopy**, **Gnarled**, **Dappled**, **Verdant**, **Rivulet**, **Detritus**, **Burgeoning**, **Sere**, **Fronds**

Notes: some words cross categories (*dappled*, *iridescent*), mood words like *liminal* and *ephemeral* can be shot through city or nature scenes, and some words are seasonal (*sere*, *burgeoning*, *murmuration*).

---

## 3. Creating words.json

**Me:** I like those words, let's use them. Also can you add color words? Save them in words.json. Each word should have its origin, which country it's from (maybe a cute little origin story behind it), pronunciation, and meaning. The meaning should come from the Oxford dictionary.

**Claude:**

Made **words.json** with 69 words: 12 light, 12 mood, 10 animals, 9 city, 10 nature, and 16 colors (vermilion, cerulean, ochre, chartreuse, mauve, taupe, sepia, indigo, cobalt, celadon, ultramarine, russet, crimson, magenta, puce, viridian).

Each word has:
- `pronunciation`: IPA plus an easy spelling like "kruh-PUS-kyuh-ler"
- `meaning`
- `origin`: `language`, `country`, and a short `story`
- `category` and a `photoHint`
- `colorHex` on the color words, for showing a swatch

Example entry:

```json
{
  "id": 18,
  "word": "halcyon",
  "partOfSpeech": "adjective",
  "category": "mood",
  "pronunciation": { "ipa": "/ˈhælsiən/", "sayIt": "HAL-see-un" },
  "meaning": "Denoting a past time that was idyllically happy and peaceful.",
  "origin": {
    "language": "Greek, via Latin",
    "country": "Ancient Greece",
    "story": "In Greek myth, Alcyone threw herself into the sea when her husband drowned, and the gods turned them both into kingfishers ('halcyons'). Her father, god of the winds, calmed the sea every winter so she could nest. Those calm days were the 'halcyon days'."
  },
  "photoHint": "A sunny, peaceful scene that feels like a happy memory."
}
```

**About the Oxford meanings:** Oxford's definitions are copyrighted, so they weren't copied word for word. Each meaning is written in Claude's own words and follows Oxford's sense of the word. The app could link to the Oxford page for each word if exact wording is needed.

Two words aren't in Oxford: *sonder* (coined in 2012) and the "cat loaf" meaning of *loaf*. Both have a `note` field.

To use it: drag the file into the Xcode project, load it with `Bundle.main.url(forResource: "words", withExtension: "json")`, and decode it with `Codable`.

---

## 4. Expanding to 90 words

**Me:** Awesome, can you add 31 more words so it's 90 in total.

**Claude:**

Adding 31 to 69 would make 100, so Claude went with the 90 total and added 21 words:

- **Light:** lambent, scintillate, incandescent
- **Mood:** nostalgia, reverie, saudade, wanderlust
- **Animals:** skulk, perch, waddle, nocturnal
- **City:** gargoyle, alcove, cul-de-sac, parapet
- **Nature:** zephyr, tendril, sylvan, bramble
- **Color:** saffron, teal

Final count: 90 words (color 18, mood 16, light 15, animals 14, nature 14, city 13), numbered 1–90, no duplicates. At one word a day, that's about three months before anything repeats.

---

## 5. MKReverseGeocodingRequest

**Me:** Explain MKReverseGeocodingRequest, without relating it to the daily vocab app. I want a fresh understanding.

**Claude:**

### What "reverse geocoding" means

| | You give it | You get back |
|---|---|---|
| **Geocoding** (forward) | an address, e.g. "1 Infinite Loop, Cupertino" | coordinates (lat, long) |
| **Reverse geocoding** | coordinates, e.g. 37.33, -122.03 | a place or address |

GPS gives numbers. Reverse geocoding turns them into something people can read.

### What the class is

`MKReverseGeocodingRequest` is MapKit's class that looks up addresses for given coordinates. Apple introduced it in June 2025 (iOS 26+), alongside `MKGeocodingRequest` for the forward direction. It replaces `CLGeocoder` from Core Location, which is deprecated in iOS 26.

### Step by step

**Step 1: Have a location** (a `CLLocation`, not a bare coordinate):

```swift
import MapKit

let location = CLLocation(latitude: 31.2253, longitude: 121.5446)
```

**Step 2: Create the request.** The initializer is failable (returns an optional):

```swift
guard let request = MKReverseGeocodingRequest(location: location) else {
    return   // couldn't create a request
}
```

**Step 3: Ask for results.** `mapItems` is async and throwing because it goes over the network:

```swift
do {
    let mapItems = try await request.mapItems
    // ...
} catch {
    print("Reverse geocoding failed: \(error)")
}
```

**Step 4: Use the result.** You get an array of `MKMapItem`. Each has an `address` (`MKAddress`) with a full address and a short address when available:

```swift
if let item = mapItems.first {
    print(item.address?.fullAddress ?? "No address")   // long form
    print(item.address?.shortAddress ?? "")            // compact form
}
```

### Full example

```swift
import MapKit

func placeName(for location: CLLocation) async -> String {
    guard let request = MKReverseGeocodingRequest(location: location) else {
        return "Unknown location"
    }
    do {
        let items = try await request.mapItems
        return items.first?.address?.shortAddress ?? "Unknown location"
    } catch {
        return "Unknown location"
    }
}

// Call from an async context, e.g. a .task { } in SwiftUI:
let name = await placeName(for: CLLocation(latitude: 31.2253, longitude: 121.5446))
```

### Why an MKMapItem instead of a string

`CLGeocoder` gave a `CLPlacemark` (a bag of address parts). The new API gives an `MKMapItem`, MapKit's general "place" object: you can put it on a `Map` as a `Marker`, open it in Apple Maps, or show a place card. One catch: individual parts like ZIP code or state aren't as easy to get as with `CLPlacemark`.

### Things to keep in mind

- **Needs a network connection.** The lookup happens on Apple's servers.
- **Rate limits exist**, even though the docs don't say so (an Apple engineer said limits are broadly similar to `CLGeocoder`). Don't call it on every GPS update; do one request per location you care about and save the result.
- **It's async.** In SwiftUI, call it inside `.task { }` or `Task { }`, never directly in `body`.
- **Results can be empty or imprecise.** Always have a fallback.

**In short:** hand it a `CLLocation`, `await` its `mapItems`, take the first `MKMapItem`, and read `address?.shortAddress` or `fullAddress`.

---

## 6. Map region math for multiple photos

**Me:** How to calculate the region math of two or multiple photos, so that I can take it as center and show my map.

**Claude:**

A MapKit region has:
- **center**: the middle point (latitude, longitude)
- **span**: how much of the map is visible, as `latitudeDelta` (height) and `longitudeDelta` (width), in degrees

The approach is a **bounding box**: the smallest rectangle containing every point.

### Step 1: Find the edges

- `minLat`: southernmost latitude
- `maxLat`: northernmost latitude
- `minLon`: westernmost longitude
- `maxLon`: easternmost longitude

### Step 2: Center = middle of the box

```
centerLat = (minLat + maxLat) / 2
centerLon = (minLon + maxLon) / 2
```

This is **not** the average of all photos. Averaging pulls the center toward clusters and can push outlying photos off-screen.

### Step 3: Span = size of the box × padding

```
latDelta = (maxLat - minLat) * padding
lonDelta = (maxLon - minLon) * padding
```

A padding of **1.3–1.5** keeps the outer pins from sitting on the screen edge.

### Step 4: Minimum span

With one photo (or several in the same spot), the span is 0. Clamp it:

```
latDelta = max(latDelta, 0.01)
lonDelta = max(lonDelta, 0.01)
```

0.01° of latitude ≈ 1.1 km.

### Worked example

| Photo | Latitude | Longitude |
|---|---|---|
| A | 31.2200 | 121.4400 |
| B | 31.2400 | 121.5000 |
| C | 31.2300 | 121.4700 |

**Step 1, edges:**
- minLat = 31.2200 (A), maxLat = 31.2400 (B)
- minLon = 121.4400 (A), maxLon = 121.5000 (B)

**Step 2, center:**
- centerLat = (31.2200 + 31.2400) / 2 = 62.4600 / 2 = **31.2300**
- centerLon = (121.4400 + 121.5000) / 2 = 242.9400 / 2 = **121.4700**

**Step 3, span with padding 1.4:**
- latDelta = (31.2400 − 31.2200) × 1.4 = 0.0200 × 1.4 = **0.0280**
- lonDelta = (121.5000 − 121.4400) × 1.4 = 0.0600 × 1.4 = **0.0840**

**Step 4, minimum check:** both are larger than 0.01, so they stay.

**Result:** center (31.2300, 121.4700), span 0.0280 × 0.0840.

### Code

```swift
import MapKit
import SwiftUI

func regionThatFits(_ coords: [CLLocationCoordinate2D],
                    padding: Double = 1.4,
                    minDelta: Double = 0.01) -> MKCoordinateRegion? {
    guard !coords.isEmpty else { return nil }

    // Step 1: edges
    let lats = coords.map(\.latitude)
    let lons = coords.map(\.longitude)
    let minLat = lats.min()!, maxLat = lats.max()!
    let minLon = lons.min()!, maxLon = lons.max()!

    // Step 2: center
    let center = CLLocationCoordinate2D(
        latitude:  (minLat + maxLat) / 2,
        longitude: (minLon + maxLon) / 2
    )

    // Steps 3 + 4: span with padding and a minimum
    let span = MKCoordinateSpan(
        latitudeDelta:  max((maxLat - minLat) * padding, minDelta),
        longitudeDelta: max((maxLon - minLon) * padding, minDelta)
    )

    return MKCoordinateRegion(center: center, span: span)
}
```

Showing it in SwiftUI:

```swift
struct PhotoMapView: View {
    let coords: [CLLocationCoordinate2D]
    @State private var position: MapCameraPosition = .automatic

    var body: some View {
        Map(position: $position) {
            ForEach(coords.indices, id: \.self) { i in
                Marker("Photo \(i + 1)", coordinate: coords[i])
            }
        }
        .onAppear {
            if let region = regionThatFits(coords) {
                position = .region(region)
            }
        }
    }
}
```

### Two things worth knowing

1. **Shortcut: `.automatic`.** `MapCameraPosition.automatic` already frames everything on the map. Do the math yourself when you need control over padding, minimum zoom, or the exact center, or when fitting points that aren't drawn as markers.
2. **Date line edge case.** Points straddling longitude ±180° (e.g. 179° and −179°) give a huge span (358°). Within one country or city this never happens. If needed, convert each point to an `MKMapRect` with `MKMapPoint(coord)`, `union` the rects, and build the region with `MKCoordinateRegion(unionRect)`.

---

## 7. Fixing the MapView.swift errors

**Me:** Help me resolve these bugs. VocabADay, 6 issues in MapView.swift:
- Type 'AllEntriesMapView' does not conform to protocol 'View'
- Invalid redeclaration of 'body'
- Value of type 'DayEntry' has no member 'location' (×3)
- Generic parameter 'T' could not be inferred

**Claude:**

All 6 errors come from one leftover chunk of code. `location` was moved from `DayEntry` to `Photo` and a new photo-based map was written, but the old version was still in the same struct below it. So `AllEntriesMapView` had two `body` properties, and the old one still used `entry.location`.

- **Invalid redeclaration of 'body'**: two `body` properties.
- **No member 'location'** (×3): the old code uses `$0.location` / `entry.location`, which no longer exist on `DayEntry`.
- **Generic parameter 'T' could not be inferred**: the broken `location` makes the old `Map(...)` call fail to type-check.
- **Does not conform to 'View'**: Swift can't tell which `body` is the real one.

**Me:** Can you show me the changes in chat instead?

**Claude:** There are only two edits, both inside `struct AllEntriesMapView`.

### Change 1: Move two properties to the top of the struct

```swift
struct AllEntriesMapView: View {
    @Environment(VocabDocument.self) var document
    @State private var region = MKCoordinateRegion() // @State because you drag, zoom this map

    // every photo that has a location, from every day
    var pins: [MapPin] {
```

### Change 2: Delete the old map code

Under the new `body` (the one ending with `.onAppear { region = regionToFit(pins.map { pin in pin.photo.location! }) }`), delete everything from the old `@Environment` line down to the closing `}` of `regionForAllEntries()`. That includes:
- the old `@Environment` and `@State` lines (moved up in Change 1)
- `var entriesWithLocation: [DayEntry]`
- the second `var body: some View` (the one using `entriesWithLocation` and `entry.location`)
- `func regionForAllEntries()`

### What the end of the struct looks like after the edits

```swift
        .ignoresSafeArea(edges: .bottom)
        .navigationTitle("Map")
        .onAppear { region = regionToFit(pins.map { pin in pin.photo.location! }) } // zoom so all photos fit
    }
}

#Preview {
    NavigationStack {
        AllEntriesMapView()
            .environment(VocabDocument())
    }
}
```

Nothing is lost by deleting `regionForAllEntries()`: `regionToFit(_:)` at the top of the file does the same math.

---

## 8. Renaming something everywhere in Xcode

**Me:** How to refactor rename something so that it renames it everywhere? I have a Mac, and I tried right-clicking on the file in Xcode but Refactor is not showing up.

**Claude:**

The Refactor option only shows up when you right-click a **name inside your code** (a struct, function, or variable), not a **file** in the left sidebar.

### Renaming a struct, function, or variable everywhere

1. Open the Swift file in the editor.
2. Right-click the name itself in the code, e.g. `AllEntriesMapView` in `struct AllEntriesMapView: View {`.
3. Choose **Refactor → Rename…**
4. Xcode shows every place that uses the name. Type the new name and press **Return** or click **Rename**.

Other ways to open it:
- **Cmd-click** the name, then choose **Rename…**
- Click the name, then **Editor → Refactor → Rename…** in the menu bar.

If the file has the same name as the type, Xcode can rename the file too.

### Renaming a file only

In the sidebar, click the file, pause, then click its name again (or select it and press **Return**). This only changes the file name, not anything inside the code.

### If Refactor is grayed out or doesn't work

- **Build first (Cmd+B).** If the project has errors or Xcode is still indexing, Rename may be grayed out.
- **Fallback: Find and Replace in the whole project.** Press **Cmd+Shift+F**, switch **Find** to **Replace**, check the matches, then **Replace All**. It's plain text replacement, so look over the results first.

For a single variable inside one function: click on it and press **Ctrl+Cmd+E** (**Edit All in Scope**).

---

## 9. Fixing errors after renaming TodayVocabView → DayView

**Me:** (Link to FinalProject on GitHub) How to fix the errors?

**Claude:** Two errors in the latest push.

### Error 1: `DayView.swift`, "Cannot find 'todayWord' in scope"

The property was renamed, but the line using it still had the old name, and the new name had a typo (`dayWrod`).

Change:

```swift
var dayWrod: Word { document.wordFor(date: date) }
```

to:

```swift
var dayWord: Word { document.wordFor(date: date) }
```

Then in `body`, change:

```swift
WordHeader(word: todayWord)
...
Text("\(dayWrod.photoHint)")
```

to:

```swift
WordHeader(word: dayWord)
...
Text(dayWord.photoHint)
```

### Error 2: `VocabADayApp.swift`, "Cannot find 'document' in scope"

`document` belongs to `VocabADayApp`, not `ContentView`. The `.environment(document)` in `WindowGroup` already passes it to every view, so delete the extra line:

```swift
struct ContentView: View {
    var body: some View {
        NavigationStack { // needed so Edit and the map icon can open new screens
            CalendarView()
        }
        .environment(document)   // ← delete this line
    }
}
```

### Small cleanup (not an error)

Comments in DayView.swift and PhotoTools.swift still say `TodayVocabView`. They don't break anything, but can be updated to `DayView`.

---

## 10. "Position is ambiguous" layout warnings

**Me:** (Screenshot of many purple warnings: "Position is ambiguous for PKPaletteToolShadowPathView" and "Position is ambiguous for PKPaletteToolImageContentView") I'm having so many layout issues.

**Claude:**

These can be safely ignored. They come from Apple's code, not yours, and don't break the app.

**How to tell:** every view name starting with **PK** is part of **PencilKit**. These are the small views inside the drawing tool palette (pen, marker, eraser) that appears in the photo editor. "Position is ambiguous" means Apple's own layout rules for those buttons don't fully pin them in place. Each tool button gets two warnings, so the list is long. It's an Apple bug and can't be fixed from your code.

The app's setup in PhotoTools.swift is fine: because of `if paperViewController == nil`, `setUpPaperKit()` runs only once, so the tool picker isn't being created over and over.

**What the icons mean:** purple warnings are **runtime issues**, logged while the app was running. Red errors and yellow build warnings are the ones that matter for whether the code builds.

**To get them out of the way:**
- In the Issue Navigator (⚠️ tab in the left sidebar), switch from **Runtime** to **Buildtime**.
- Or type a file name like `MapView` into the filter box at the bottom.
- The list resets every time you run the app.

Only check layout warnings again if one names **your** views, or if something looks wrong on screen.

## Final project: Vocab a Day

### New word every day

- https://github.com/M-Manda/molab-2026-ima-manda_/tree/main/FinalProject
  Here's my plan (week 10 and 11 wiki) and my code. I want new words every day. Give me step by step instruction and explanation if there are any codes.

  Use the class examples and Apple's own code where you can, and say where each piece of code comes from. Load the word list from a JSON file inside the app, like Apple's SwiftUI tutorial "Building Lists and Navigation" (the Landmarks app) loads its JSON with load().

**Answer:**

Yes, same as before: small steps, you type the code yourself, every line has a comment, and each step says where the code comes from. I read your current code on GitHub, so these steps fit what you already have.

**Answer to your wiki question ("where should the word list come from?"):** put it in a JSON file inside the app (`words.json`). It works offline and needs no API key. You can add a `mongolian` field to it later for the stretch goal. You already know how to decode JSON from week 6, so the only new part is reading a file from the app bundle instead of from Documents.

#### Step 0: Commit first
Commit and push what you have now, so you can go back if something breaks.

#### Step 1: Make a `Word` type
**File › New › File from Template › Swift File**, name it `Word.swift`. This is the same idea as `DayEntry`, just smaller.

```swift
import Foundation

// One word from words.json
// Codable so JSONDecoder can turn the file into [Word] (same as DayEntry)
struct Word: Codable {
    var word: String
    var meaning: String
}
```

#### Step 2: Make `words.json`
**File › New › File from Template**, scroll down to **Other › Empty**, and name it `words.json`. Check that the VocabADay target is ticked. Your project uses synced folders, so Xcode copies this file into the app automatically.

The keys `word` and `meaning` have to match the property names in `Word` exactly, or decoding fails.

```json
[
  { "word": "Halcyon", "meaning": "Peaceful, calm, or tranquil (often used to describe quiet, golden moments of respite)." },
  { "word": "Serendipity", "meaning": "Finding something good by chance, without looking for it." },
  { "word": "Ephemeral", "meaning": "Lasting for a very short time." },
  ...
]
```

(The list had 30 words. You replaced it with your own words.json in the next question.)

You can add, remove, or reorder words whenever you want.

#### Step 3: Add a bundle loader to `SaveLoadJSON.swift`
Add this at the bottom of the file. It's the `loadJSON` function you already have, with one line changed: it looks in **`Bundle.main`** (the files that ship inside the app, which are read-only) instead of the Documents folder. This pattern comes from the `load()` function in `ModelData.swift` in Apple's SwiftUI tutorial *Building Lists and Navigation* (the Landmarks app).

```swift
// Load a JSON file that ships INSIDE the app (read-only), e.g. words.json
// based on load() in ModelData.swift from Apple's SwiftUI tutorial "Building Lists and Navigation" (Landmarks)
func loadBundleJSON<T: Decodable>(_ type: T.Type, fileName: String) throws -> T {
    // Bundle.main = the app package. url(forResource:) finds a file inside it. nil if it's not there
    guard let filePath = Bundle.main.url(forResource: fileName, withExtension: nil) else {
        throw CocoaError(.fileNoSuchFile) // same kind of error Data(contentsOf:) throws for a missing file
    }
    let jsonData = try Data(contentsOf: filePath) // file -> bytes
    let decoder = JSONDecoder()
    return try decoder.decode(type, from: jsonData) // bytes -> swift value
}
```

#### Step 4: Load the words and pick one per day in `VocabDocument.swift`

**4a.** Add these properties under `let saveFileName = "vocab.json"`:

```swift
var words: [Word] = [] // the word list from words.json. Empty until init loads it
let startDate = DateComponents(calendar: .current, year: 2026, month: 11, day: 11).date! // day 0 = the day I started the project
```

**4b.** Change `init()` so it also loads the words:

```swift
init() {
    model = VocabModel(JSONfileName: saveFileName)
    do {
        words = try loadBundleJSON([Word].self, fileName: "words.json") // [Word].self = "an array of Word"
    } catch {
        print("words.json error", error) // usually a typo in the JSON, or a key that doesn't match Word
    }
}
```

**4c.** Add this function anywhere inside the class, for example under `fileName(for:)`:

```swift
// Which word belongs to this date. Same date -> always the same word
func wordFor(date: Date) -> Word {
    if words.isEmpty { // words.json failed to load. Don't crash (dividing by 0 below would)
        return Word(word: "Halcyon", meaning: "Peaceful, calm, or tranquil.")
    }
    let calendar = Calendar.current
    // startOfDay = midnight, so 9am and 11pm on the same day count as the same day
    let dayNumber = calendar.dateComponents([.day],
                                            from: calendar.startOfDay(for: startDate),
                                            to: calendar.startOfDay(for: date)).day! // days between start and this date
    let index = ((dayNumber % words.count) + words.count) % words.count // wrap around the list. Works for negative numbers too
    return words[index]
}
```

Here's the math worked out, with 30 words and day 0 = Nov 11:

- Nov 11 → `dayNumber = 0` → `((0 % 30) + 30) % 30 = 30 % 30 = 0` → `words[0]` = **Halcyon**
- Nov 12 → `dayNumber = 1` → `((1 % 30) + 30) % 30 = 31 % 30 = 1` → **Serendipity**
- **Today, Dec 3:** Nov 11 to Nov 30 is 19 days, plus 3 more days = 22 → `((22 % 30) + 30) % 30 = 52 % 30 = 22` → `words[22]` = **Meander**
- Dec 11 → `dayNumber = 30` → `((30 % 30) + 30) % 30 = 30 % 30 = 0` → **Halcyon** again (the list starts over)
- Nov 10, one day *before* the start → `dayNumber = -1`. In Swift, `-1 % 30` is **-1**, and `words[-1]` would crash. That's why the formula adds `words.count`: `((-1) + 30) % 30 = 29 % 30 = 29` → the last word.

You don't save the word list anywhere. The date alone decides the word, so it's the same word all day, even if you close and reopen the app.

#### Step 5: Use it in `TodayVocabView.swift`

**5a.** Delete these two lines (you get to keep your promise 😄):

```swift
let word = "Halcyon" // It's hardcoded only for now. I'll fix it later. I promise
let meaning = "Peaceful, ..."
```

and put this in their place:

```swift
var todayWord: Word { document.wordFor(date: Date()) } // computed property: asks the document every time the view draws
```

**5b.** Now fix the places that used `word` and `meaning`. Xcode will show red errors on each of them, which helps you find them:

```swift
Text(todayWord.word)        // was Text(word)
    .font(.largeTitle)
    .bold()
Text(todayWord.meaning)     // was Text(meaning)
```

In `loadImage()` and `saveCameraPhoto(_:)`:

```swift
document.saveImage(data: data, date: Date(), word: todayWord.word) // was word: word
```

#### Step 6: Show the saved word in `CalendarView.swift`
Every `DayEntry` already stores its `word` when you save a photo, so the calendar can show which word went with which day. Put this just **above** the `// big photo of the tapped day` comment:

```swift
// the word I learned that day (saved in DayEntry when the photo was saved)
if let entry = document.model.findEntry(date: selectedDate) {
    Text(entry.word).font(.title2).bold()
}
```

Saving the word in the entry, instead of recalculating it, protects your history. If you reorder `words.json` later, old days still show the word you actually learned. Entries you made before today will all say "Halcyon", which is correct, because that's the word they were saved with.

#### Step 7: Test it
1. Run the app. Today's Vocab should show **Meander**.
2. To check tomorrow's word without waiting, temporarily change `todayWord` to:
   ```swift
   var todayWord: Word { document.wordFor(date: Calendar.current.date(byAdding: .day, value: 1, to: Date())!) }
   ```
   It should show **Panacea**. Then change it back to `Date()`.
3. Add a photo, open the Calendar, and tap today. You should see "Meander" above the photo.

If you see "Halcyon" with the short meaning "Peaceful, calm, or tranquil." (no part in parentheses), `words.json` didn't load. Check the Xcode console for the `words.json error` message. It's usually a missing comma or quote in the JSON.

#### Step 8: Commit
Something like "New word every day from words.json".

Also, there's a `VocabADay copy` folder next to `VocabADay` in `FinalProject/`. If you don't need it, deleting it might help with the "confused with all the files" problem.

When this works, send me the link again and I'll check it. I can also write your Week 12 wiki entry then.

---

- (uploaded words.json) Use this instead and give me the instruction from step 0 according to this file.

**Answer:**

Here are the steps again from Step 0, rewritten for your new `words.json`. Your file has more information per word than the old one (pronunciation, origin story, photo hint, and colors for some words), so the `Word` type is bigger and the Today screen shows more. If you already started the earlier version, replace those pieces with these.

I checked the file. It has 90 words, the ids go 1 to 90 in order, and the same keys appear in every word except two: `colorHex` (only the 18 color words have it) and `origin.note` (only 2 words have it). Those two become optionals (`?`) in Swift.

#### Step 0: Commit first
Commit and push what you have now, so you can go back if something breaks.

#### Step 1: Add `words.json` to the project
Drag your file from Finder into the `VocabADay` folder in Xcode's left sidebar, the same folder as `ContentView.swift`. If Xcode asks, tick **Copy items if needed** and the **VocabADay** target. Make sure the file is named exactly **`words.json`**, because the code looks for that name. Your project uses synced folders, so Xcode packs the file into the app automatically.

#### Step 2: Make the types that match the file
**File › New › File from Template › Swift File**, name it `Word.swift`.

Each `{ }` in the JSON becomes a struct, and each key becomes a property with **exactly the same name**. Your file has objects inside objects (`pronunciation` and `origin` inside each word), so you need one struct for each level. It's the same idea as `DayEntry`, just with nesting.

```swift
import Foundation

// The whole file: { "version": 1, "categories": [...], "words": [...] }
struct WordList: Codable {
    var version: Int
    var categories: [String]
    var words: [Word]
}

// One word inside "words"
struct Word: Codable, Identifiable { // Identifiable because it already has an id (1...90). Useful later for the vocab test
    var id: Int
    var word: String
    var partOfSpeech: String
    var category: String          // "light", "mood", "animals", "city", "nature", "color"
    var colorHex: String?         // only the 18 color words have this, so optional (nil for the rest)
    var pronunciation: Pronunciation
    var meaning: String
    var origin: Origin
    var photoHint: String         // idea for what to photograph today
}

// "pronunciation": { "ipa": ..., "sayIt": ... }
struct Pronunciation: Codable {
    var ipa: String               // /ˈhælsiən/
    var sayIt: String             // HAL-see-un
}

// "origin": { "language": ..., "country": ..., "story": ..., "note": ... }
struct Origin: Codable {
    var language: String
    var country: String
    var story: String
    var note: String?             // only 2 words (sonder, loaf) have a note
}
```

If even one name is spelled differently (for example `partofSpeech`), decoding fails for the whole file. Step 4 makes sure you'll see that error right away.

#### Step 3: Add a bundle loader to `SaveLoadJSON.swift`
Add this at the bottom of the file. It's your `loadJSON` with one change: it looks in `Bundle.main` (the files packed inside the app, which are read-only) instead of the Documents folder. The pattern comes from `load()` in `ModelData.swift` in Apple's SwiftUI tutorial *Building Lists and Navigation* (the Landmarks app).

```swift
// Load a JSON file that ships INSIDE the app (read-only), e.g. words.json
// based on load() in ModelData.swift from Apple's SwiftUI tutorial "Building Lists and Navigation" (Landmarks)
func loadBundleJSON<T: Decodable>(_ type: T.Type, fileName: String) throws -> T {
    // Bundle.main = the app package. url(forResource:) finds a file inside it. nil if it's not there
    guard let filePath = Bundle.main.url(forResource: fileName, withExtension: nil) else {
        throw CocoaError(.fileNoSuchFile) // same kind of error Data(contentsOf:) throws for a missing file
    }
    let jsonData = try Data(contentsOf: filePath) // file -> bytes
    let decoder = JSONDecoder()
    return try decoder.decode(type, from: jsonData) // bytes -> swift value
}
```

#### Step 4: Load the words and pick one per day in `VocabDocument.swift`

**4a.** Add these two properties under `let saveFileName = "vocab.json"`:

```swift
var words: [Word] = [] // the 90 words from words.json
let startDate = DateComponents(calendar: .current, year: 2026, month: 12, day: 3).date! // day 0 = first word (crepuscular)
```

I set the start date to **today (Dec 3)**. Your list is sorted by category and starts with word 1, so it makes sense to begin at the top today.

**4b.** Change `init()`:

```swift
init() {
    model = VocabModel(JSONfileName: saveFileName)
    do {
        let wordList = try loadBundleJSON(WordList.self, fileName: "words.json") // decode the whole file
        words = wordList.words // keep only the array of words
    } catch {
        // words.json ships with the app, so if it doesn't load it's my bug, not the user's.
        // Crash right away with the reason (Landmarks does the same with fatalError)
        fatalError("Couldn't load words.json: \(error)")
    }
}
```

`fatalError` sounds scary, but it's helpful here. If there's a typo in the JSON or a name doesn't match, the app stops immediately and the console tells you which key is the problem, so the bug can't hide.

**4c.** Add this function inside the class, for example under `fileName(for:)`:

```swift
// Which word belongs to this date. Same date -> always the same word
func wordFor(date: Date) -> Word {
    let calendar = Calendar.current
    // startOfDay = midnight, so 9am and 11pm on the same day count as the same day
    let dayNumber = calendar.dateComponents([.day],
                                            from: calendar.startOfDay(for: startDate),
                                            to: calendar.startOfDay(for: date)).day! // days between start and this date
    let index = ((dayNumber % words.count) + words.count) % words.count // wrap around the list. Works for negative numbers too
    return words[index]
}
```

Here's the math worked out, with `words.count = 90` and day 0 = Dec 3:

- **Dec 3 (today)** → `dayNumber = 0` → `((0 % 90) + 90) % 90 = (0 + 90) % 90 = 90 % 90 = 0` → `words[0]` = **crepuscular** (id 1)
- **Dec 4** → `dayNumber = 1` → `((1 % 90) + 90) % 90 = 91 % 90 = 1` → `words[1]` = **gloaming** (id 2)
- In general, `index = id − 1`, because arrays start at 0 and your ids start at 1.
- **When does the list run out?** Dec 3 → Dec 31 is 28 days. Add January (31) to get 59, and February (28) to get 87. Three more days reaches **March 3, 2027**, which is `dayNumber = 90` → `((90 % 90) + 90) % 90 = (0 + 90) % 90 = 0` → back to crepuscular. So you get 90 days without a repeat.
- **A day before the start, e.g. Nov 13** → `dayNumber = −20`. In Swift, `−20 % 90 = −20`, and `words[−20]` would crash. Adding `words.count` fixes it: `(−20 + 90) % 90 = 70 % 90 = 70` → `words[70]` = scintillate. This only matters if something asks for an old date's word. Old entries already have their word saved (see Step 6).

#### Step 5: Show the word in `TodayVocabView.swift`

**5a.** Delete these two lines:

```swift
let word = "Halcyon" // It's hardcoded only for now. I'll fix it later. I promise
let meaning = "Peaceful, ..."
```

and put this in their place:

```swift
var todayWord: Word { document.wordFor(date: Date()) } // computed property: asks the document every time the view draws
```

**5b.** Replace the top of your `VStack` (the old `Text(word)` and `Text(meaning)`, down to the first `Spacer()`) with this:

```swift
VStack {
    Text(todayWord.word) // lowercase, like a dictionary entry
        .font(.largeTitle)
        .bold()
    Text("\(todayWord.partOfSpeech) · \(todayWord.pronunciation.sayIt)") // adjective · HAL-see-un
        .font(.subheadline)
        .foregroundStyle(.gray)
    Text(todayWord.meaning)

    // DisclosureGroup = tap to open/close. Keeps the long story hidden until you want it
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

    Text("📷 \(todayWord.photoHint)") // what to take a picture of today
        .font(.footnote)
        .italic()
    Spacer()
    // ... your photo / Rectangle code stays the same from here
```

**5c.** There's more text above the photo now, so change `.frame(height: 400)` to `.frame(height: 300)` in **both** places (the `image` and the `Rectangle`). If it's still crowded on your phone, wrap the whole `VStack` in `ScrollView { }`.

**5d.** In `loadImage()` and `saveCameraPhoto(_:)`, change `word: word` to:

```swift
document.saveImage(data: data, date: Date(), word: todayWord.word)
```

Xcode will show red errors anywhere `word` or `meaning` is still used, so you can follow those until there are none left.

#### Step 6: Show the saved word in `CalendarView.swift`
Put this just **above** the `// big photo of the tapped day` comment:

```swift
// the word I learned that day (saved in DayEntry when the photo was saved)
if let entry = document.model.findEntry(date: selectedDate) {
    Text(entry.word).font(.title2).bold()
}
```

The calendar shows the word that was saved with the entry. It doesn't recalculate it. That's why your old entries will still say "Halcyon", which is correct, and why reordering `words.json` later won't change your history.

#### Step 7: Test it
1. Run the app. Today should show **crepuscular · kruh-PUS-kyuh-ler**, and the photo hint should be about the sky after sunset. Tap "Where it comes from" to open the story.
2. To check another day without waiting, temporarily change `todayWord` to:
   ```swift
   var todayWord: Word { document.wordFor(date: Calendar.current.date(byAdding: .day, value: 1, to: Date())!) }
   ```
   `value: 1` should show **gloaming**. `value: 23` should show **sonder**, which also shows the note. Change it back to `Date()` when you're done.
3. Add a photo, open the Calendar, and tap today. "crepuscular" should appear above the photo.

If the app crashes on launch, read the console. A message like `keyNotFound(... "sayIt")` means a name in `Word.swift` doesn't match the JSON.

#### Step 8 (optional): Color swatch for the color words
The 18 color words have a `colorHex` like `"#E34234"`. SwiftUI's `Color` can't read hex strings by itself, so make a new Swift file, `ColorHex.swift`:

```swift
import SwiftUI

// Turns "#E34234" into a SwiftUI Color. nil if the text isn't valid hex
extension Color {
    init?(hex: String) { // init? = an initializer that can fail and return nil
        let digits = hex.replacingOccurrences(of: "#", with: "") // "E34234"
        guard let number = UInt64(digits, radix: 16) else { return nil } // read it as a base-16 number
        let red   = Double((number >> 16) & 0xFF) / 255 // first 2 hex digits
        let green = Double((number >> 8)  & 0xFF) / 255 // middle 2
        let blue  = Double(number & 0xFF) / 255         // last 2
        self.init(red: red, green: green, blue: blue)
    }
}
```

Here's how the math works for vermilion, `#E34234`:

- Each pair of hex digits is one color channel, from 0 to 255: `E3`, `42`, `34`.
- `>> 16` shifts right by 16 bits, which is 4 hex digits. `E34234 → E3`, then `& 0xFF` keeps only the last 2 digits → `E3` = 14×16 + 3 = **227** → 227 / 255 = **0.89** red
- `>> 8` shifts by 2 hex digits: `E34234 → E342`, then `& 0xFF` keeps the last 2 → `42` = 4×16 + 2 = **66** → 66 / 255 = **0.26** green
- No shift: `E34234`, then `& 0xFF` → `34` = 3×16 + 4 = **52** → 52 / 255 = **0.20** blue
- We divide by 255 because SwiftUI's `Color(red:green:blue:)` takes numbers from 0 to 1.

Then in `TodayVocabView`, right under the word's `Text`, add:

```swift
if let hex = todayWord.colorHex, let color = Color(hex: hex) { // only color words have a hex
    RoundedRectangle(cornerRadius: 8)
        .fill(color)
        .frame(width: 60, height: 30)
}
```

To test it, set the test value from Step 7 to `53`. That's index 53, which is id 54, **vermilion**, and a red rectangle should appear.

#### Step 9: Commit
Something like "New word every day from words.json".

When it works, send me the repo link and I'll check it. I can also write the Week 12 wiki entry. Your answer to "where should the daily word list come from?" is now: "my own words.json, packed into the app."

---

### Location and map

- I'm ready for location and map view. On today's view, the map is placed under the picture. If there's no map it shows nothing. In the calendar, it also shows the map under the picture and you can scroll the whole page. In the navigation stack, add map. In that you should be able to see a map that shows you all the pictures placed on the map. When you upload a photo or take a photo it uses the location of the photo, is that possible? It should also show the location if there's any at the right bottom corner, small in white with black shadow.

  For library photos, read the GPS stored inside the photo with ImageIO (Apple docs: CGImageSourceCopyPropertiesAtIndex, kCGImagePropertyGPSDictionary). For the place name, use MKReverseGeocodingRequest from WWDC25 "Go further with MapKit".

**Answer:**

Yes, both can work, but they get the location in different ways:

- **Photos from your library** usually have GPS coordinates stored inside the image file (its EXIF metadata). We can read them straight from the photo data, and this needs no permission.
- **Photos from the camera** don't. `UIImagePickerController` gives you only the pixels, with no GPS. So for camera photos we use the phone's current location at the moment you take the picture. That needs location permission, and the class sample **09-Location** already shows how.

I read your latest code (the `ScrollView` in Today, `words.json`, and `startDate` Dec 1). The first version of the steps used my own `LocationFinder` class and the newer `Map { Marker }` API. You asked me to use 09-Location instead (next question), so the steps that you actually followed are in the next answer. The parts that stayed the same were:

- **Step 1:** location permission (Privacy - Location When In Use Usage Description).
- **Reading GPS from library photos** with ImageIO (`locationFromPhoto`), flipping S and W to negative:
  - Shanghai: `31.2304 N`, `121.4737 E` → `(31.2304, 121.4737)`
  - New York: `40.7128 N`, `74.0060 W` → `(40.7128, −74.0060)`
  - Without the W check, the New York pin would land at `+74.0060`, which is in Kyrgyzstan.
- **The place name** with `MKReverseGeocodingRequest` (new in iOS 26, WWDC25 "Go further with MapKit"), looked up in the background after saving and saved in the entry.
- **The corner text** as an overlay put *before* `.frame(height: 400)`, so it sits on the photo's corner instead of the frame's corner. The frame is the full width of the screen and 400 tall, but a landscape photo inside it is only about 270 tall.

---

- Wait, use this (pasted molab-itp/09-Location: LocationApp.swift, ContentView.swift, LocationManager.swift).

  Use 09-Location's LocationManager as it is, its Location struct, and its Map(coordinateRegion:annotationItems:) with MapMarker. Use MapAnnotation for the map with photos.

**Answer:**

Got it. I'll build the location part on 09-Location instead of my own `LocationFinder`. Three pieces come straight from the sample:

- **`LocationManager.swift`**: copied as it is. It starts the GPS as soon as it's created.
- **`Location` struct**: the sample's `id` + `latitude` + `longitude` + `coordinate`, which is already `Codable`. Each `DayEntry` saves one of these.
- **Maps**: the sample's style, `Map(coordinateRegion:annotationItems:)` with `MapMarker`, plus `MapAnnotation` for the photo pins.

The sample doesn't cover reading the location stored inside a **library photo** or turning coordinates into a **place name**, so those two parts stay from my last message, adjusted to use `Location`.

One heads-up: the sample is from 2022, so Xcode will show **yellow deprecation warnings** on `Map(coordinateRegion:)`, `MapMarker`, `MapAnnotation` and `didChangeAuthorization`. They're warnings, not errors, so the app still builds and runs.

If you already made `LocationFinder.swift` or `EntryMap.swift` from my last message, delete them. Everything below replaces them.

#### Step 0: Commit first

#### Step 1: Location permission (same as before)
Blue project icon › **VocabADay** target › **Info** › **+** › **Privacy - Location When In Use Usage Description**, value: `Saves where you took today's photo`.

#### Step 2: `Location.swift`, the struct from the sample
New Swift file. This is the struct from the top of 09-Location's `ContentView.swift`, moved into its own file:

```swift
import Foundation
import CoreLocation

// from molab-itp/09-Location ContentView.swift
// Doubles because CLLocationCoordinate2D isn't Codable (can't go in the JSON)
struct Location: Identifiable, Codable, Equatable {
    let id: UUID
    let latitude: Double
    let longitude: Double
    var coordinate: CLLocationCoordinate2D { // computed: built from the Doubles, not saved
        CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
    }
}
```

#### Step 3: `LocationManager.swift`, copied from the sample
New Swift file. Paste the sample's `LocationManager.swift` **exactly as you sent it**, with no changes. We only use `lastLocation` from it. `init()` already calls `requestWhenInUseAuthorization()` (the popup) and `startUpdatingLocation()`, so it starts working as soon as it's created.

#### Step 4: Save a `Location` in `DayEntry.swift`

```swift
import Foundation

struct DayEntry: Identifiable, Codable {
    var id = UUID()
    var date = Date()
    var word: String = ""
    var imageFile: String? = nil
    var filteredFile: String? = nil
    var showTime: Bool = true
    var location: Location? = nil   // where the photo was taken (Location.swift). nil = no location
    var placeName: String? = nil    // "Shanghai, China". Looked up after saving (needs internet)

    // text for the photo's corner: the name if we have it, otherwise the numbers
    var locationText: String? {
        if let placeName { return placeName }
        if let location {
            return String(format: "%.4f, %.4f", location.latitude, location.longitude) // 09-Location uses "%+.6f", same idea
        }
        return nil
    }
}
```

**Why 4 decimals:** 1° of latitude ≈ 111,000 m, so 0.0001° × 111,000 = **11.1 m**. That's precise enough for the corner label.

Your old `vocab.json` still loads. Missing optional keys just become `nil`.

#### Step 5: Read the location stored in a library photo, in `PhotoLocation.swift`
New Swift file. The sample doesn't cover this. It uses Apple's ImageIO framework (`CGImageSourceCopyPropertiesAtIndex`, `kCGImagePropertyGPSDictionary`) and now returns your `Location`:

```swift
import Foundation
import ImageIO // reads metadata inside photo files

// photo bytes -> where it was taken. nil if the photo has no GPS (screenshots, downloads, location turned off)
func locationFromPhoto(data: Data) -> Location? {
    guard let source = CGImageSourceCreateWithData(data as CFData, nil) else { return nil } // open the bytes as an image file
    guard let properties = CGImageSourceCopyPropertiesAtIndex(source, 0, nil) as? [String: Any] else { return nil } // all metadata
    guard let gps = properties[kCGImagePropertyGPSDictionary as String] as? [String: Any] else { return nil } // the GPS part

    guard var latitude = gps[kCGImagePropertyGPSLatitude as String] as? Double,
          var longitude = gps[kCGImagePropertyGPSLongitude as String] as? Double else { return nil }

    // EXIF stores positive numbers + a letter. Location uses minus for south and west
    if gps[kCGImagePropertyGPSLatitudeRef as String] as? String == "S" { latitude = -latitude }
    if gps[kCGImagePropertyGPSLongitudeRef as String] as? String == "W" { longitude = -longitude }

    return Location(id: UUID(), latitude: latitude, longitude: longitude)
}
```

Here's how the sign math works:

- **Shanghai:** `31.2304 "N"` and `121.4737 "E"`. Neither is S or W, so nothing changes → `(31.2304, 121.4737)`.
- **New York:** `40.7128 "N"` and `74.0060 "W"`. The ref is W, so `longitude = −74.0060` → `(40.7128, −74.0060)`.
- Without the W check, the New York pin would land at `+74.0060`, which is in Kyrgyzstan.

#### Step 6: Save the location and look up the place name in `VocabDocument.swift`

**6a.** Add `import MapKit` under `import SwiftUI`.

**6b.** Replace `saveImage`:

```swift
func saveImage(data: Data, date: Date, word: String, location: Location?) {
    let name = fileName(for: date) + ".jpg"
    saveImageFile(data: data, fileName: name)
    if var entry = model.findEntry(date: date) { // replacing today's photo
        entry.imageFile = name
        entry.filteredFile = nil
        entry.date = date
        entry.location = location // nil if the new photo has no location
        entry.placeName = nil     // the old name belonged to the old photo
        updateItem(item: entry)
    } else { // first photo today
        let entry = DayEntry(date: date, word: word, imageFile: name, location: location)
        addItem(item: entry)
    }
    if let location { // only look up a name if there is a location
        Task { await savePlaceName(location: location, date: date) } // in the background, saving doesn't wait
    }
}
```

**6c.** Add this below it:

```swift
// coordinates -> "Shanghai, China". Needs internet, so it runs after the photo is saved
// MKReverseGeocodingRequest is new in iOS 26 (WWDC25 "Go further with MapKit"), replaces the old CLGeocoder
func savePlaceName(location: Location, date: Date) async {
    let clLocation = CLLocation(latitude: location.latitude, longitude: location.longitude) // the request wants a CLLocation
    guard let request = MKReverseGeocodingRequest(location: clLocation) else { return }
    do {
        let mapItems = try await request.mapItems // ask Apple Maps what's at this spot
        if var entry = model.findEntry(date: date) {
            entry.placeName = mapItems.first?.addressRepresentations?.cityWithContext // city + country/state
            updateItem(item: entry) // saves the JSON again with the name
        }
    } catch {
        print("place name error", error) // offline: locationText shows the numbers instead
    }
}
```

`TodayVocabView` will show red errors until Step 8. That's expected.

#### Step 7: Small map under a photo, in `EntryMap.swift`
New SwiftUI file. This uses the sample's `Map(coordinateRegion:annotationItems:)` + `MapMarker` style:

```swift
import SwiftUI
import MapKit

// small map with one pin, shown under a photo
// Map(coordinateRegion:annotationItems:) + MapMarker from molab-itp/09-Location ContentView.swift
struct EntryMap: View {
    let location: Location

    var body: some View {
        // the sample uses delta 0.001. 0.005 shows a bit more of the neighborhood
        let region = MKCoordinateRegion(center: location.coordinate,
                                        span: MKCoordinateSpan(latitudeDelta: 0.005, longitudeDelta: 0.005))
        Map(coordinateRegion: .constant(region), // .constant = a binding that never changes, so the map stays on the pin
            interactionModes: [],                // no dragging, so scrolling the page doesn't get stuck on the map
            annotationItems: [location]) { location in // one-item array, like locations() in the sample
            MapMarker(coordinate: location.coordinate)
        }
        .frame(height: 200)
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }
}
```

**What delta means in meters:** 1° of latitude ≈ 111,000 m.

- The sample's `0.001` → 0.001 × 111,000 = **111 m** tall.
- Our `0.005` → 0.005 × 111,000 = **555 m** tall.

**Why `.constant` and not `@State`:** in the sample, `region` is `@Published` because you drag the map around. This map just shows one spot, so a fixed region is enough. And because `region` is computed from `location`, it moves to the right place by itself when you tap another day in the Calendar.

#### Step 8: Update `TodayVocabView.swift`

**8a.** Add these next to your other `@State` lines:

```swift
@StateObject var locationManager = LocationManager() // from 09-Location. Starts the GPS when Today opens
var todayEntry: DayEntry? { document.model.findEntry(date: Date()) } // today's saved entry, nil = no photo yet
```

`@StateObject` is the older partner of `ObservableObject`, the same way `@State` goes with `@Observable` (your `VocabDocument`). It works exactly like in the sample.

**8b.** Replace your `if let image = …` photo block (keep the `else { Rectangle … }` as it is):

```swift
if let image = document.imageFor(date: Date()) {
    image
        .resizable()
        .scaledToFit()
        // overlay BEFORE .frame, so the text sits on the photo's corner, not the frame's
        .overlay(alignment: .bottomTrailing) {
            if let place = todayEntry?.locationText {
                Text(place)
                    .font(.caption)                    // small
                    .foregroundStyle(.white)
                    .shadow(color: .black, radius: 2)  // readable on bright photos
                    .padding(8)
            }
        }
        .frame(height: 400)
} else {
    // ... your Rectangle "No picture yet" stays the same
}

// where today's photo was taken. Shows nothing if there's no location
if let location = todayEntry?.location {
    EntryMap(location: location)
}
```

**Why the order matters:** `.frame(height: 400)` is a box the full width of the screen. A landscape photo inside it is only about 270 tall. With the overlay after `.frame`, the text would float below the photo. Put before `.frame`, the overlay is exactly the photo's size.

**8c.** Pass the location when saving:

```swift
func loadImage() {
    Task {
        guard let data = try? await selectedItem?.loadTransferable(type: Data.self) else { return }
        let location = locationFromPhoto(data: data) // GPS stored inside the photo (Step 5)
        document.saveImage(data: data, date: Date(), word: todayWord.word, location: location)
    }
}

func saveCameraPhoto(_ image: UIImage) {
    guard let data = image.jpegData(compressionQuality: 0.8) else { return }
    // camera photos have no GPS inside, so use where the phone is right now
    var location: Location? = nil
    if let last = locationManager.lastLocation { // same as locations() in 09-Location ContentView
        location = Location(id: UUID(), latitude: last.coordinate.latitude, longitude: last.coordinate.longitude)
    }
    document.saveImage(data: data, date: Date(), word: todayWord.word, location: location)
}
```

#### Step 9: `CalendarView.swift`, with the whole page scrolling

**9a.** Under `let blanks = …`, add:

```swift
let entry = document.model.findEntry(date: selectedDate) // tapped day's entry, nil = nothing that day
```

**9b.** Wrap the `VStack` in a `ScrollView`, and replace everything from `// the word I learned that day` down to `Spacer()` with the code below. Delete the `Spacer()`, because it does nothing inside a `ScrollView`.

```swift
ScrollView { // whole page scrolls
    VStack {
        // ... HStack < December 2026 > and LazyVGrid stay the same ...

        if let entry {
            Text(entry.word).font(.title2).bold()
        }

        // big photo with the place in the corner
        if let image = document.imageFor(date: selectedDate) {
            image.resizable().scaledToFit()
                .overlay(alignment: .bottomTrailing) { // before .frame, same reason as Today
                    if let place = entry?.locationText {
                        Text(place)
                            .font(.caption)
                            .foregroundStyle(.white)
                            .shadow(color: .black, radius: 2)
                            .padding(8)
                    }
                }
                .frame(maxHeight: 300)
        }

        // map under the photo. Nothing if that day has no location
        if let location = entry?.location {
            EntryMap(location: location)
        }
    }
    .padding()
}
.navigationTitle("Calendar")
```

#### Step 10: Map of all entries, in `AllEntriesMapView.swift`
New SwiftUI file. This uses the sample's `Map(coordinateRegion:annotationItems:)` again, but with `MapAnnotation`, the version of `MapMarker` that can show any view (your photo) instead of a pin:

```swift
import SwiftUI
import MapKit

// every photo I've taken, placed where I took it
// Map(coordinateRegion:annotationItems:) from molab-itp/09-Location, MapAnnotation instead of MapMarker to show photos
struct AllEntriesMapView: View {
    @Environment(VocabDocument.self) var document
    @State private var region = MKCoordinateRegion() // @State because you drag/zoom this map (sample uses @Published)

    var entriesWithLocation: [DayEntry] {
        document.model.items.filter { $0.location != nil } // skip entries without a location
    }

    var body: some View {
        Map(coordinateRegion: $region, annotationItems: entriesWithLocation) { entry in
            MapAnnotation(coordinate: entry.location!.coordinate) { // ! is safe: the filter removed every nil
                VStack(spacing: 2) {
                    if let image = document.imageFor(date: entry.date) {
                        image
                            .resizable()
                            .scaledToFill()
                            .frame(width: 50, height: 50)
                            .clipShape(RoundedRectangle(cornerRadius: 8))
                            .overlay(RoundedRectangle(cornerRadius: 8).stroke(.white, lineWidth: 2)) // white border
                            .shadow(radius: 3)
                    }
                    Text(entry.word)
                        .font(.caption2).bold()
                        .padding(.horizontal, 4)
                        .background(.white, in: Capsule())
                }
            }
        }
        .ignoresSafeArea(edges: .bottom)
        .navigationTitle("Map")
        .onAppear { region = regionForAllEntries() } // zoom so all photos fit
    }

    // a region that contains every entry
    func regionForAllEntries() -> MKCoordinateRegion {
        let locations = entriesWithLocation.map { $0.location! }
        if locations.isEmpty { // no photos with a location yet: show the whole world
            return MKCoordinateRegion(center: CLLocationCoordinate2D(latitude: 0, longitude: 0),
                                      span: MKCoordinateSpan(latitudeDelta: 180, longitudeDelta: 360))
        }
        let latitudes = locations.map { $0.latitude }
        let longitudes = locations.map { $0.longitude }
        let minLat = latitudes.min()!, maxLat = latitudes.max()! // ! is safe: not empty (checked above)
        let minLon = longitudes.min()!, maxLon = longitudes.max()!

        let center = CLLocationCoordinate2D(latitude: (minLat + maxLat) / 2,   // halfway between
                                            longitude: (minLon + maxLon) / 2)
        let span = MKCoordinateSpan(latitudeDelta: max((maxLat - minLat) * 1.5, 0.01),   // 1.5 = some space around the edges
                                    longitudeDelta: max((maxLon - minLon) * 1.5, 0.01))  // 0.01 = minimum, for a single photo
        return MKCoordinateRegion(center: center, span: span)
    }
}

#Preview {
    NavigationStack {
        AllEntriesMapView()
            .environment(VocabDocument())
    }
}
```

**The region math, with two photos:** A at `(31.23, 121.47)` and B at `(31.22, 121.54)`.

- Latitudes: min = 31.22, max = 31.23
  - center = (31.22 + 31.23) / 2 = 62.45 / 2 = **31.225**
  - delta = (31.23 − 31.22) × 1.5 = 0.01 × 1.5 = **0.015**
- Longitudes: min = 121.47, max = 121.54
  - center = (121.47 + 121.54) / 2 = 243.01 / 2 = **121.505**
  - delta = (121.54 − 121.47) × 1.5 = 0.07 × 1.5 = **0.105**
- **With only one photo:** max − min = 0, so 0 × 1.5 = 0. A span of 0 would zoom in infinitely, so `max(0, 0.01)` = **0.01** (≈ 1.1 km).

Then in **`ContentView.swift`**, add under Calendar:

```swift
NavigationLink {
    AllEntriesMapView()
} label: {
    Text("Map")
}
```

#### Step 11: Test it
On your phone:

1. Open Today and tap **Allow While Using App**.
2. **Take a picture.** The place name should show in the bottom-right corner (or the numbers, if you're offline), with the map below.
3. **Add a picture** from your library taken somewhere else. The corner and the map should jump to that place. A screenshot should show no text and no map.
4. Calendar: tap today. You should see the word, the photo with the place, and the map, and the page should scroll.
5. Map: photos and words should appear where they were taken.

If a library photo that should have a location shows nothing, tap **Options** at the top of the photo picker and make sure **Location** is included.

On the simulator, the sample's LocationManager needs **Simulator › Features › Location › Custom Location…** to get any location at all.

Old entries won't have a location until you re-add their photo.

#### Step 12: Commit
Something like "Location with 09-Location LocationManager, maps in Today/Calendar, map of all entries".

When it builds, send me the link and I'll check it. If the yellow warnings bother you later, each deprecated piece has a newer replacement: `Map { Marker(...) }` and `Annotation`, from WWDC23 "Meet MapKit for SwiftUI".

---

### Past days

- Now I want to be able to upload photos for the previous days but not for the future days. Add another navigation link under Today's Vocab and before Calendar and Map where you can scroll and choose a date from November 1st till today. The words appear next to the date in that selection. When you choose the date, it kinda works like today's vocab view, but with that day.

**Answer:**

I read your latest code. Here's the plan for past days:

- Your Today screen can already do everything a past day needs. It just has `Date()` (right now) written in 7 places. So instead of copying the whole screen, we give it a **`date` property** that defaults to today, and replace `Date()` with `date`. Then "Today's Vocab" stays exactly the same, and a past day is the same screen with a different date.
- A new **Past Days** list shows Nov 1 → today, each with its word, and links to that screen. Future days can't be uploaded to because they're never in the list.

**I also found a bug to fix first.** In `VocabDocument.saveImage`, the `else` branch makes the new entry but never adds it. The `addItem(item: entry)` line is missing. So the first photo of a new day (and every past day you'll add now) wouldn't be saved. Xcode probably shows a yellow warning there: "Initialization of immutable value 'entry' was never used".

#### Step 0: Commit first

#### Step 1: Fix the missing `addItem` in `VocabDocument.swift`
In `saveImage`, change the `else` branch to:

```swift
} else { // if there is no entry for this day yet, make a new one
    let entry = DayEntry(date: date, word: word, imageFile: name, location: location)
    addItem(item: entry) // ← this line was missing, so new days never got saved
}
```

#### Step 2: Give `TodayVocabView` a date

**2a.** Under `@Environment(VocabDocument.self) var document`, add:

```swift
var date = Date() // which day this screen shows. Default = today, so TodayVocabView() still works as before
                  // Past Days passes a different one: TodayVocabView(date: someDay)
```

Because it has a default value, Swift's automatic initializer lets you call **both** `TodayVocabView()` (today) and `TodayVocabView(date: day)` (another day). That's why ContentView's "Today's Vocab" link doesn't need to change.

**2b.** Replace every `Date()` in the file with `date`. Press **⌘F** in Xcode and search for `Date()`. You should find these 7:

```swift
var todayWord: Word { document.wordFor(date: date) }                  // 1
var todayEntry: DayEntry? { document.model.findEntry(date: date) }    // 2
if let image = document.imageFor(date: date) {                        // 3 the photo
.disabled(document.imageFor(date: date) == nil)                       // 4 Draw button
if let image = document.uiImageFor(date: date) {                      // 5 fullScreenCover for the editor
document.saveImage(data: data, date: date, word: todayWord.word, location: location) // 6 in loadImage()
document.saveImage(data: data, date: date, word: todayWord.word, location: location) // 7 in saveCameraPhoto()
```

When you're done, the only `Date()` left should be the one in `var date = Date()`. The names `todayWord` and `todayEntry` now mean "this screen's day". That's fine, but if you want, right-click them › **Refactor › Rename** to `dayWord` and `dayEntry`.

**2c.** Show the date in the title when it's not today. Replace `.navigationTitle("Today")` with:

```swift
// isDateInToday = is this date today? Today -> "Today", otherwise "Nov 14"
.navigationTitle(Calendar.current.isDateInToday(date) ? "Today" : date.formatted(.dateTime.month(.abbreviated).day()))
```

**2d.** In the editor's `fullScreenCover`, pass the date along:

```swift
PhotoEditorView(image: image, date: date)
```

#### Step 3: Let `PhotoEditorView.swift` save to the right day
Right now **Done** always saves the drawing to `Date()`, which is today. A drawing on Nov 14's photo would land on today instead.

Under `let image: UIImage`, add:

```swift
let date: Date // which day's entry the drawing belongs to (from TodayVocabView)
```

and in the Done button change:

```swift
document.saveFilteredImage(data: data, date: date) // was date: Date()
```

#### Step 4: The list of days, in `PastDaysView.swift`
New SwiftUI file:

```swift
import SwiftUI

// every day from November 1 to today, with that day's word. Tap one to add or change its photo
struct PastDaysView: View {
    @Environment(VocabDocument.self) var document

    // all days from the first word day (Nov 1) until today. Never tomorrow, so no future uploads
    var days: [Date] {
        let calendar = Calendar.current
        let start = calendar.startOfDay(for: document.startDate) // Nov 1, the same day the word list starts
        let today = calendar.startOfDay(for: Date())
        let count = calendar.dateComponents([.day], from: start, to: today).day! // days between them
        // 0...count includes both ends, so Nov 1 AND today are in the list
        let allDays = (0...count).map { n in calendar.date(byAdding: .day, value: n, to: start)! } // Nov 1 + n days
        return allDays.reversed() // newest at the top. Remove .reversed() for Nov 1 at the top
    }

    var body: some View {
        List {
            ForEach(days, id: \.self) { day in // Date is Hashable, so it can be its own id
                NavigationLink {
                    TodayVocabView(date: day) // same screen as Today, but for this day
                } label: {
                    HStack {
                        // small photo if that day already has one
                        if let image = document.imageFor(date: day) {
                            image.resizable().scaledToFill()
                                .frame(width: 36, height: 36)
                                .clipShape(RoundedRectangle(cornerRadius: 6))
                        } else {
                            RoundedRectangle(cornerRadius: 6)
                                .fill(Color.green.opacity(0.15))
                                .frame(width: 36, height: 36)
                        }
                        Text(day.formatted(.dateTime.weekday(.abbreviated).month(.abbreviated).day())) // "Sat, Nov 1"
                        Spacer()
                        Text(document.wordFor(date: day).word) // that day's word
                            .bold()
                    }
                }
            }
        }
        .navigationTitle("Past Days")
    }
}

#Preview {
    NavigationStack {
        PastDaysView()
            .environment(VocabDocument())
    }
}
```

**How many rows, worked out for today (Dec 3):**

- `start` = Nov 1, `today` = Dec 3
- Nov 1 → Nov 30 is 29 days, and Nov 30 → Dec 3 is 3 more, so `count = 29 + 3 = 32`
- `0...32` has 32 + 1 = **33** numbers, which gives 33 rows: Nov 1 + 0 = Nov 1, …, Nov 1 + 32 = Dec 3
- Check: November has 30 days, plus Dec 1, 2, 3 = 30 + 3 = 33 ✓
- Tomorrow `count` becomes 33, so the list grows by one row each day by itself.

**Why `document.startDate`:** your word list starts on Nov 1 (`startDate` in `VocabDocument`), so the list starts there too. Nov 1 shows **crepuscular** (word 1), Nov 2 shows **gloaming**, and so on, which matches what Today shows on those days.

#### Step 5: Add the link in `ContentView.swift`
Between "Today's Vocab" and "Calendar":

```swift
NavigationLink {
    PastDaysView()
} label: {
    Text("Past Days")
}
```

#### Step 6: Test it
1. **Past Days** should show today at the top and Sat, Nov 1 at the bottom, with a word on every row and no dates after today.
2. Tap **Nov 14** (or any day). The title should say "Nov 14" and the word should match that row. **Add a picture**, and the photo, its location in the corner, and the map should appear.
3. Go back. Nov 14 now has a thumbnail. Open **Calendar** › November › tap 14: same photo and map. Open **Map**: the photo should be there too.
4. Tap **Draw** on that past day and press Done. The drawing should stay on Nov 14, not move to today (this tests Step 3).
5. **Today's Vocab** should work exactly like before.

One thing to know: **Take a picture** on a past day saves where you are *now*, since a camera can't take a photo in the past. If you'd rather only allow it for today, add `|| !Calendar.current.isDateInToday(date)` inside its `.disabled(...)`.

#### Step 7: Commit
Something like "Past Days list, photos for previous days, fix missing addItem".

Send me the link when it builds and I'll check it.

---

- Can't I add it to an existing file?

**Answer:**

Yes. Swift lets you put more than one view in a file. The one-file-per-view habit is only to make things easier to find, not a rule.

The best fit is **`ContentView.swift`**, because that's where the "Past Days" link lives, so the menu and the list it opens sit together. (`TodayVocabView.swift` would also work, since the list opens that screen.)

Paste the whole `struct PastDaysView: View { ... }` **below** the closing `}` of `struct ContentView`, outside it, not inside it. The file ends up like this:

```swift
import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationStack {
            List {
                // ... Today's Vocab, Past Days, Calendar, Map links
            }
            .navigationTitle("Vocab a Day")
        }
    }
}

// every day from November 1 to today, with that day's word. Tap one to add or change its photo
struct PastDaysView: View {
    @Environment(VocabDocument.self) var document

    var days: [Date] {
        // ... same as before
    }

    var body: some View {
        // ... same as before
    }
}

#Preview {
    ContentView()
        .environment(VocabDocument())
}
```

A few things to check:

- **Don't add a second `import SwiftUI`.** The one at the top of the file covers both structs.
- **Preview:** you can drop `PastDaysView`'s `#Preview`, since tapping "Past Days" in the ContentView preview gets you there anyway. If you want to keep it, a file can have more than one `#Preview`, and Xcode shows them as tabs in the canvas.
- **The red error to watch for:** if Xcode says *"Cannot find 'PastDaysView' in scope"*, the struct probably ended up *inside* ContentView's braces. Check that ContentView's last `}` comes before `struct PastDaysView`.

Everything else in the steps stays the same. Step 4 just becomes "paste into ContentView.swift" instead of "new file".

---

- What was the thing that makes it scrollable that I used in today vocab view?

  It's ScrollView (Apple docs) with safeAreaInset to keep the buttons at the bottom.

**Answer:**

It's **`ScrollView`**. It wraps the `VStack` in `TodayVocabView.swift`, so the word, meaning, story, photo, and map can all scroll when they're taller than the screen:

```swift
// https://developer.apple.com/documentation/swiftui/scrollview
ScrollView {
    VStack(spacing: 12) {
        // word, meaning, DisclosureGroup, photo, map...
    }
    .padding()
}
```

It works together with **`.safeAreaInset(edge: .bottom)`**. That keeps the button bar (Take a picture / Draw / Add a picture) stuck to the bottom of the screen, so the buttons stay put while the content scrolls above them. `.background(.bar)` gives that bar the blurry background, so text scrolling underneath doesn't show through messily.

You used the same `ScrollView` in `CalendarView.swift`, so the photo and map under the calendar can scroll too.

---

### Planning the rest of the app

- Here are the things I wanna add (voice recording, note, 50 m rule, vocab test, fix location, intro, dinosaur animation, example sentences, pronunciation, multiple pictures a day, calendar as the main view, "More information", Firebase). What do you think?

  My professor suggested using arrays for multiple pictures a day. Use 10-SpeakUp for the voice recording, like in my proposal.

**Answer:**

It's a good list. Most items make the app more personal and get people walking to new places, which is the goal you set. A few things I'd point out before you start, though, because the order matters more than the list.

**Do multiple photos per day first.** Your professor is right about arrays. This one changes the **data model**: `DayEntry` goes from one `imageFile` and one `location` to an array of photos, each with its own file, location, place name, and note. Almost everything else on your list depends on that shape:

- **Notes:** a note on the word belongs to the day, but a note on a picture belongs to each photo, so it needs the array.
- **The 50 m rule** checks every photo's location.
- **The calendar thumbnail, the corner text, the small map, and the big map** all have to handle "which photo?"

If you build notes or the 50 m rule first, you'll rewrite them after the switch. Doing it first also means only one migration of your saved `vocab.json`.

**Two pairs on your list are the same feature.**
- **"Voice recording for the pronunciation" and "Voice recordings so the user can hear the correct pronunciation."** Do you mean *you record yourself* saying the word (like 10-SpeakUp), or *the app says it correctly*? Hearing it said correctly doesn't need any recordings: Apple's text-to-speech (`AVSpeechSynthesizer`) can say any word in a few lines. That makes a nice pair with recording yourself, so you can play both and compare.
- **"Example sentence" and "More information with the original plus 1 example sentence."** That's one task: add an `example` field to `words.json` for all 90 words, rename the `DisclosureGroup`, and show it inside. I can write the 90 sentences for you to check if you want.

**Calendar as the main view is a good simplification.** It replaces three things (the Today link, Past Days, and the Calendar page) with one screen: today highlighted and opened by default, and tapping a past day opens that day. Future days just aren't tappable. Your `TodayVocabView(date:)` already works for any day, so this is mostly moving things around, not new logic.

**Decide the rules for the 50 m limit before coding it.** The distance check itself is easy, because `CLLocation` has `distance(from:)`, which returns meters. The questions are what the rule should be:

- 50 m from **every photo you've ever taken**, or only from **today's** photos? With "ever", your dorm and classroom get used up in a week. That forces exploring, but it could also get frustrating.
- What about a **photo with no location** (a screenshot, or location turned off)? If it's allowed, the rule is easy to get around. If it's blocked, it fails every time GPS fails, which brings us to the next point.

**The location bug probably has a simple cause.** I'd guess one of these:

1. **Camera:** if you take the picture within a few seconds of opening Today, GPS hasn't found you yet, so `lastLocation` is still `nil`.
2. **Library:** the photo was a screenshot, or location was turned off in the picker's **Options**.
3. `LocationManager` is created fresh **every time** you open the Today screen, so it starts from zero each time.

We could add a `print` to see which one it is. Fix this **before** the 50 m rule, since that rule depends on location working.

**Vocab test.** It needs a design first:

- Which words? Probably only the days you actually added a photo for.
- What format? Multiple choice, word → meaning, is the simplest. Showing your own photo and asking "which word was this?" would be more memorable and more yours.

The step count unlock from your proposal isn't on this list. Did you drop it, or does it still belong with the test?

**The smaller items.**
- **Intro / guided tour:** Apple's **TipKit** makes the little pop-up tips ("Tap a day to add a photo") and is fairly quick to add. A one-page welcome screen on first launch is even quicker.
- **Dinosaur animation:** where does it appear, and what does it do? Is it from an earlier homework? It sounds like a fun reward, for example after passing the test.

**Firebase last, and it's the biggest item.** Letting users see each other's entries means more than signing in. Photos have to go up to **Firebase Storage**, entries go into **Firestore**, and every view has to show other people's entries next to yours. You did MakeItSo in week 9, so Auth and Firestore are familiar, but this is easily the largest item on the list. Also note that your proposal said **opt-in** sharing, while this list says users can see each other's entries. Pick one, because it changes the design.

**My suggested order:**
1. Multiple photos per day (arrays) + notes + fix location
2. Calendar as the home screen + "More information" + example sentences
3. Pronunciation: text-to-speech, then record yourself
4. The 50 m rule
5. Vocab test
6. Intro tips + dinosaur
7. Firebase sharing

If time runs short, cut from the bottom. Steps 1–5 alone are already a full app.

When is the final presentation? That decides whether all 13 items fit or whether we should mark some as stretch goals now. Once I know, I'll write the step-by-step for #1 (multiple photos with arrays), the same way as before.

---

- Would the 50 m rule slow things down? Also, is the note on a picture the one that we do with the markup tool (PaperKit, from WWDC25 "Meet PaperKit")?

**Answer:**

**1. Would the 50 m rule slow things down?**

No. The check is only arithmetic on numbers that are already in memory. It never opens a photo file and never uses the internet.

When you save a photo, the app would loop over the saved locations:

```swift
let newPlace = CLLocation(latitude: new.latitude, longitude: new.longitude)
for old in allPhotoLocations {
    let oldPlace = CLLocation(latitude: old.latitude, longitude: old.longitude)
    if newPlace.distance(from: oldPlace) < 50 { // distance in meters
        // too close: don't save
    }
}
```

Here's how much work that is:
- Each `distance(from:)` is a few dozen math operations (some sines and cosines, because the Earth is round). A phone does billions of operations per second.
- Even a lot of photos is small: 90 days × 3 photos a day = **270 checks**.
- 270 checks take well under a millisecond, so you'd never notice. It's the same kind of math the map already does every time it draws your pins.

The things in your app that **are** slow are elsewhere: loading full-size photos (the thumbnail question), waiting for the GPS to find you, and the place-name lookup over the internet. The 50 m rule touches none of them.

The only way the rule could *feel* slow is if it has to wait for a location before it can decide. That's the location bug again, not the check itself, which is one more reason to fix location first.

**2. Is the note on a picture the markup tool?**

Not quite. They're different things:

| | **Markup (PaperKit)**, what you have now | **Note**, what I meant |
|---|---|---|
| What it is | Drawing or text *on top of the photo* | A separate text box *below* the photo, like a caption or journal line |
| How it's saved | Baked into the pixels: when you press Done, `finishedImage` draws it into `2026-12-10-edited.jpg` | A `String` in `vocab.json`, like `word` or `placeName` |
| Can you edit it later? | No. It's part of the image now, so you'd have to start a new drawing | Yes. Tap and type, like any text field |
| Covers the photo? | Yes | No |
| Can the app read it? | No. It's just pixels | Yes, so later you could search it, show it in the vocab test, or share it on Firebase |

So the markup text works like writing on a printed photo with a marker, and a note works like writing on the back of the photo.

It depends on what you meant by "note on the word or the picture":
- If you meant **writing on the photo**, you already have it with the markup tool's text, so you can cross that item off.
- If you meant **writing something about the day** (where you were, why this photo fits the word, a sentence using the word), that's a note: one `TextField` plus one `String` property. That fits your app well, because using the word in your own sentence is a good way to remember it.

Which one did you mean?

---

- Each photo can have writing on the photo with the markup tool, which is already implemented, but I also wanna add a note that you write about the day or the word, not just that specific picture. On the today view, there will be multiple pictures that you scroll from left to right instead of one picture. If there's only one picture, or no picture, there won't be any change. In the map below, you'll be able to see all the pictures uploaded for that day, and under the map you'll be able to take a note for today. Don't give any code yet.

**Answer:**

I like it. A note that belongs to the day is actually simpler than what I described before: it's **one text per day**, not one per photo. So it stays a single property on the day's entry, and only the photos become an array. Here's how I'd picture it:

```
word, meaning, More information
[ photo 1 | photo 2 | photo 3 ]   ← swipe left/right, dots show how many
          place name in each photo's corner
[ map with a pin for every photo of that day ]
[ note for the day: type here... ]
[ Take a picture | Draw | Add a picture ]   ← stays at the bottom
```

With one photo or none, it looks the same as now, just as you want.

**Things to decide before we write code:**

1. **File names will clash.** Photos are named after the date right now (`2026-12-10.jpg`), so a second photo on the same day would **overwrite** the first. Each photo needs its own name, for example `2026-12-10-1.jpg`, `2026-12-10-2.jpg`, or a random ID. The edited version follows the same pattern.

2. **"Add a picture" changes meaning.** Today it *replaces* the photo. With an array it *adds* one more. That means you'll also want a way to **delete** a photo (for example, a trash button on the photo that's showing). Otherwise a mistake stays forever, and with the 50 m rule, a bad photo would also block that spot for good.

3. **Draw has to know which photo.** The app needs to remember which photo is on screen right now (the page you swiped to), so Draw, the corner text, and delete all act on that one.

4. **The map under the photos** shows several pins, so it should zoom to fit all of that day's photos. That's the same min/max math as your big Map page, so you can reuse it. A nice extra would be to highlight the pin of the photo you're currently looking at, so swiping the photos also moves the focus on the map.

5. **Other screens change a little too:**
   - The **Calendar** square can only show one thumbnail. I'd use the first photo of the day.
   - The **big Map** gets one pin per *photo* instead of one per day.
   - The **50 m rule** checks every photo.

6. **The note:**
   - **Days with no photo:** should the note box still show? I'd say yes, since you might want to write about the word even before you've found something to photograph. Right now an entry only gets created when you save a photo, so the note would need to be able to create the day's entry too.
   - **When to save:** saving after every typed letter is simplest, and it means nothing gets lost if you leave the screen.
   - **The keyboard:** the note box sits near the bottom, so the keyboard will cover it and the button bar. SwiftUI mostly handles that by scrolling, but you'll want a way to close the keyboard, like a Done button or tapping outside.

7. **Your existing photos.** The saved `vocab.json` has the old shape (one `imageFile` per day). We can either **convert** the old entries into one-photo arrays when the app loads, which takes a bit more code, or **delete the app once and start fresh**, if what you have now is only test photos.

**My questions for you:**
- Should there be a **delete** button for photos?
- Should the **note box** show even on days with no photos?
- Keep your current photos (convert them) or **start fresh**?
- Calendar thumbnail = **the first photo** of the day, OK?

Once you answer these, I'll write the steps.

---

- Is that like Instagram? I like the file names 2026-12-10-1.jpg, 2026-12-10-2.jpg. I want an X on the top right corner that deletes the photo, only on that day's view. You can only draw on a photo when you're first uploading it. Reuse the same map math. Saving after every letter, isn't that too much work? Isn't there a Swift tool for the keyboard?

  For the swiping photos, use TabView with the .page style (Apple docs). For closing the keyboard, use scrollDismissesKeyboard and a keyboard toolbar with @FocusState.

**Answer:**

**Is the swiping like Instagram?**
Yes, exactly like an Instagram post with several photos: swipe left and right, with little dots underneath showing how many there are and which one you're on. SwiftUI has this built in, so you don't have to build the swiping or the dots yourself.

**Drawing only when you upload: good call.**
That removes the "which photo?" problem completely. The flow becomes:
1. Take or pick a photo.
2. The drawing editor opens right away.
3. **Done** saves it, whether you drew something or not. **Cancel** throws the photo away.

That also means the **Draw** button disappears from the bottom bar. And since a photo can't be redrawn later, we only need to save **one file per photo** (the finished one), instead of an original plus an `-edited` copy. That's less to keep track of.

One thing to watch: the camera and the editor are both full-screen, so the editor has to open *after* the camera closes. I'll handle that in the steps.

**The X in the top-right corner, only on the day view: works.**
One question: should it ask "Delete this photo?" first? The X is small and sits right where your thumb swipes, so it's easy to hit by accident, and a deleted photo can't come back. A confirmation popup is only a few lines.

**File names:** `2026-12-10-1.jpg`, `-2`, `-3`. One small rule: if you delete photo 2 and then add a new one, it should become `-4`, not reuse `-2`. Using the next number after the highest means a new photo can never overwrite an old file.

**Is saving after every letter too much work?**
For you, it's actually the *least* code: one line that says "when the note changes, save". For the phone, it's also no problem. Your `vocab.json` is a few kilobytes of text, and writing that takes about a millisecond, while you type maybe 5 letters a second.

The other options need more code. Saving when the keyboard closes or when you leave the screen means handling every way you could leave: the back button, swiping back, closing the app. If you miss one, the note is lost. So saving on every change is both simpler and safer.

**Is there a built-in way to handle the keyboard?**
Yes, two built-in tools, and you can use both:
- **Swipe down to hide it**, like in Messages. It's one modifier on your `ScrollView`, and it fits your screen well since everything already scrolls.
- **A "Done" button on top of the keyboard.** SwiftUI lets you put buttons in a little bar that sits right above the keyboard. Tapping it closes the keyboard.

The keyboard opens by itself when you tap the note box, so you don't need to do anything for that part.

**Start fresh:** after the change, you'll delete the app from your phone and simulator once, so the old `vocab.json` (one photo per day) doesn't try to load into the new shape (an array).

So the only open question is whether the X should ask "Delete this photo?" first. Once you answer, I'll write the step-by-step.

---

- Yes, ask with a popup before deleting. Don't start giving code yet.

  Use confirmationDialog (Apple docs), like deleting in the Photos app.

**Answer:**

Yes, the X will show a confirmation popup first. SwiftUI has two built-in styles for this:

- **Alert:** a box in the middle of the screen with "Delete this photo?" and two buttons, **Delete** in red and **Cancel**.
- **Confirmation dialog:** slides up from the bottom with a red **Delete Photo** and a **Cancel** under it. This is what the Photos app uses when you delete a picture.

Either one is a few lines. I'd go with the bottom one since it matches what people already know from Photos, but tell me if you prefer the middle box.

Here's everything we've agreed on, so you can check it before I write the steps:

**Day view (Today and past days)**
- Photos swipe left and right like an Instagram post, with dots underneath. With one photo or none, it looks the same as now.
- Each photo shows its own place name in the bottom-right corner.
- An **X** in each photo's top-right corner asks "Delete this photo?" before deleting. It only appears on the day view.
- The drawing editor opens right after you take or pick a photo. **Done** saves it (drawing or not), and **Cancel** throws it away. No drawing later, so the **Draw** button goes away.
- The map under the photos shows a pin for every photo that day, zoomed to fit all of them, reusing the big Map's min/max math.
- Under the map, a note for the day. It shows even with no photos, saves on every change, hides when you swipe down, and has a **Done** button above the keyboard.

**Saving**
- One file per photo: `2026-12-10-1.jpg`, `-2`, `-3`. New photos use the next number after the highest, so a number is never reused.
- One note per day, stored in that day's entry.
- Start fresh: delete the app once after the change.

**Other screens**
- Calendar square shows the first photo of the day.
- Big Map gets one pin per photo.
- The 50 m rule (later) checks every photo.

Let me know when you're ready, and which popup style you want, and I'll write the step-by-step.

---

### Cleanup

- There are two folders here, VocabADay and VocabADay copy. VocabADay's location doesn't work. I'm confused between these two.

**Answer:**

**The "VocabADay copy" folder is empty leftovers, so you can delete it.** `VocabADay` is your real project.

Here's what happened, from your repo's history:
- On **Dec 3 at 11:04 am**, you deleted the copy's code. It was an old backup from *before* location was added: it had no `Location.swift`, `LocationManager.swift` or maps.
- 30 seconds later, two small Xcode files came back in a new commit: `contents.xcworkspacedata` and `UserInterfaceState.xcuserstate`. Xcode writes those on its own when a project window is still open, so the copy was probably still open in Xcode when you deleted it.
- What's left has **no Swift files and no project file**, so it can't even be opened or built.

**To clean up:** close any Xcode window showing "VocabADay copy", delete the folder in Finder, then commit and push. After that, only `VocabADay` remains.

**Location in `VocabADay`:** I checked the code and the setup, and both look right:
- The location permission text is in the project settings.
- `LocationManager` is the 09-Location one, and Today creates it.
- Camera photos use `lastLocation`, and library photos read their GPS with `locationFromPhoto`.

So it's most likely one of the causes we talked about, not a typo. These checks will tell us which one, and none of them need new code:

1. **Is the permission turned on?** On your phone, go to **Settings › Privacy & Security › Location Services › VocabADay**. It should say **While Using the App**. If you ever tapped "Don't Allow", iOS never asks again, and the app silently gets no location.
2. **Does it fail for camera photos, library photos, or both?** They get their location in completely different ways, so this narrows it down a lot.
3. **Watch the Xcode console** while you run on your phone. `LocationManager` already prints messages:
   - `locationManager didChangeAuthorization authorizedWhenInUse` means permission is OK.
   - `locationManager didUpdateLocations …` means the GPS is working.

   If you take a photo **before** the first `didUpdateLocations` line shows up, the GPS hadn't found you yet, and that photo gets no location.
4. **For a library photo that fails:** open it in the Photos app and swipe up. If no map appears there, the photo itself has no location, which is normal for screenshots and saved images. If it *does* have a map, check that **Location** is included under **Options** in the photo picker.

Try these and tell me what you see: camera or library, what the Settings screen says, and whether the console lines appear. Then I'll know exactly what to fix. We can fold that fix into the multiple-photos steps, since the location code is changing there anyway.

---

- My VocabADay has too many files, and I remember copy and pasting one of the professor's files. If there is any unnecessary code, help me delete it, and help me merge the files as much as possible. Don't change the way things work right now, just delete and move code around.

**Answer:**

I went through all 19 Swift files. Here's what I found and a plan that takes you from **19 files to 8**. Nothing changes how the app works: the code is only deleted where it's unused, and everything else just moves.

#### What's unused (safe to delete)

**1. Most of `LocationManager.swift` from 09-Location.** That's the professor's file you remember pasting. Your app only reads `lastLocation`. The rest was for the sample's own screen, which had a map that followed you around and showed lat/lon text. Nothing in your app calls these:
- `region`, `delta`, `regionInited`
- `userLatitude`, `userLongitude`, `centerLatitude`, `centerLongitude`
- `centerUserLocation()`, plus the `if !regionInited { … }` part inside `didUpdateLocations`
- `import MapKit` (it was only needed for `region`)

**Keep** `locationStatus`, `statusString` and the two `print`s. They're how you'll debug the location problem in the Xcode console.

**2. `showTime`.** This is left over from week 8's time stamp, which isn't drawn anywhere anymore. Delete:
- `var showTime: Bool = true` in `DayEntry`
- the whole `saveShowTime(...)` function in `VocabDocument`

Your saved `vocab.json` still loads after this, because the decoder simply ignores keys it doesn't know.

**3. One duplicate line in `CalendarView`.** `let entry = document.model.findEntry(date: selectedDate)` already exists at the top, but further down it's looked up again: `if let entry = document.model.findEntry(date: selectedDate)`. Change that line to just `if let entry`. It does the same thing without searching twice.

**Keep `remove(fileName:)`** in `SaveLoadJSON.swift`, even though nothing uses it yet. The **X delete button** you're about to add needs exactly this function to delete the photo file.

#### The new layout: 8 files

| New file | What goes in it | Merged from |
|---|---|---|
| `VocabADayApp.swift` | The app + the main menu | VocabADayApp, **ContentView** |
| `Models.swift` | Data types: what gets saved | VocabModel (rename), **DayEntry**, **VocabModelJSON**, **Word** |
| `VocabDocument.swift` | All saving and loading | VocabDocument, **SaveLoadJSON** |
| `Location.swift` | Everything location | Location, **LocationManager**, **PhotoLocation** |
| `TodayVocabView.swift` | The day screen | (no change) |
| `CalendarView.swift` | Ways to pick a day | CalendarView, **PastDaysView** |
| `MapViews.swift` | Both maps | EntryMap (rename), **AllEntriesMapView** |
| `PhotoTools.swift` | Camera + drawing | MarkupEditor (rename), **CameraPicker**, **PhotoEditorView** |

Plus `words.json`. That's 11 files gone.

#### How to merge each file in Xcode
Do this once for each **bold** file in the table:

1. Open the file you're moving, and select everything **below** its header comment and `import` lines.
2. **Cut** it (⌘X), then **paste** it at the bottom of the destination file.
3. Look at the moved file's `import` lines. If the destination doesn't have that import yet, add it at the top. For example, `Location.swift` needs `import ImageIO` and `import Combine` once `PhotoLocation` and `LocationManager` move in. Don't add duplicates.
4. Delete the now-empty file: right-click › **Delete** › **Move to Trash**.
5. Press **⌘B** to build. If it builds, do the next one.

**To rename a file:** click its name in the left sidebar, press **Enter**, and type the new name. Renaming a file never breaks code, because Swift finds types by their names, not by their file names.

#### Two tips to keep it organized
- **Keep the source comments with the code you move.** Lines like `// from molab-itp/09-Location` and `// based on 06-ImageEditDemoJSON` should travel with their code. That's how you (and your professor) can still tell where each part came from.
- **Put a `// MARK: -` line above each section**, for example `// MARK: - LocationManager` or `// MARK: - Reading GPS from photos`. Xcode lists these in the bar at the top of the editor, so you can click to jump straight to a section in a long file. That makes bigger files as easy to navigate as separate small ones.

**Previews:** a file can have more than one `#Preview`, so you can keep them. Or delete the ones for `PastDaysView` and `AllEntriesMapView`, since you can reach both screens from the ContentView preview.

#### When you're done
- **⌘B** builds with no new errors. The yellow warnings from the old map code will still be there, and that's expected.
- Run it, and Today, Past Days, Calendar and Map all work exactly as before.
- Commit: "Clean up: remove unused code, merge into 8 files".

**Optional:** the `VocabADayTests` and `VocabADayUITests` folders are Xcode's empty templates, and you've never used them. Don't delete them in Finder, because the project still points to them. If you want them gone, remove them in Xcode: blue project icon › select the test target › **–** button at the bottom of the targets list.

This layout also has room for what's coming next: the multiple photos and the note go into `Models.swift` + `VocabDocument.swift`, the X and the photo carousel into `TodayVocabView.swift`, and the 50 m rule into `Location.swift`.

---

- Wait, I want the time stamp. It should appear under the location at the bottom right corner. Use the time it was taken if I used the camera, and the original time it was taken when loading from the library. Time displays like 23:59. Tell me how CalendarView.swift would look, keeping in mind it's the main view now.

  Read the original time from the photo's EXIF metadata with ImageIO, the same way as the GPS.

**Answer:**

**Time stamp:** good catch. Then `showTime` shouldn't simply be deleted. It should be replaced with a real **photo time**:

- **Camera:** the time you pressed the shutter.
- **Library:** the original time stored in the photo's metadata (EXIF `DateTimeOriginal`). This is the same place we already read the GPS from, so `locationFromPhoto` can read both in one go.
- **Shown** under the location in the bottom-right corner, small and white with a black shadow, in 24-hour format: `23:59`.
- **If a library photo has no time stored** (some screenshots and downloaded images), I'd show no time rather than a wrong one, the same way the location is hidden when it's missing.

Since every photo will have its own time once photos become an array, the time belongs in each **photo**, next to its location, not in the day's entry. So I'd add it in the multiple-photos steps rather than now. For the cleanup, still delete `showTime` and `saveShowTime`. That was the old on/off switch for the time stamp, and the new time replaces it.

One detail to know: a photo's stored time has **no time zone**. It's whatever the camera's clock said. So a photo taken at 15:00 in Shanghai shows `15:00` even if you look at it in New York. For a journal, that's exactly what you want.

**`CalendarView.swift` as the main screen**

When the calendar becomes home, two things become unnecessary:
- **The menu (ContentView)**, because the app opens straight onto the calendar.
- **The Past Days list**, because tapping a day on the calendar does the same job.

So I'd **delete** `PastDaysView` instead of merging it, and the file would hold just the calendar. Here's how the screen would look:

```
┌─────────────────────────────────┐
│ Vocab a Day                 🗺   │ ← map button opens the big Map
│                                 │
│  <      December 2026      >    │ ← > greyed out on the current month
│ Sun Mon Tue Wed Thu Fri Sat     │
│      1   2   3   4   5   6     │ ← days with photos show the first photo
│  7   8   9  (10) 11  12  13    │ ← (10) = today, outlined
│ 14  15  16  17  18  19  20     │ ← future days greyed, can't tap
│ ─────────────────────────────── │
│ crepuscular                     │ ← the selected day (starts on today)
│ adjective. kruh-PUS-kyuh-ler    │
│ meaning…   ▸ More information   │
│ [ photo 1 | photo 2 ] • •       │
│ [ map of that day's photos ]    │
│ [ note for the day… ]           │
│─────────────────────────────────│
│ Take a picture     Add a picture│ ← stays at the bottom
└─────────────────────────────────┘
```

How it works:
- **It opens on today.** Today is outlined and already selected, so today's word, photos, map and note show below the calendar. That's your "default day view".
- **Tap a past day**, and the bottom half switches to that day, on the same screen. You don't need to navigate anywhere.
- **Two different highlights:** *today* always has an outline, and the *selected* day gets a filled background. That way you can tell them apart when you're looking at Nov 14.
- **Future days** are greyed out and can't be tapped, which replaces Past Days' "no future" rule. Days before Nov 1 (before your word list starts) are greyed too.
- **Month arrows:** **>** stops at the current month, and **<** stops at November 2026.
- **The Map** moves from the menu to a small map icon in the top-right corner.

**What changes in other files because of this:**
- **`TodayVocabView`** becomes the bottom half of this screen, so it should be renamed **`DayView`**. It also has to give up its own `ScrollView` and button bar, because the calendar screen scrolls the whole page (calendar + day) as one. Two scroll views inside each other fight over your finger.
- **`VocabADayApp`** opens `CalendarView` directly, and `ContentView` is deleted.

**The simpler alternative:** keep the calendar on top, and tapping a day **opens** the day view as its own screen (like Past Days does now). That needs fewer changes, because `TodayVocabView` stays as it is, but you lose the "everything on one screen" feel and need an extra tap to see today.

Which do you want: **everything on one screen** (my sketch above), or **tap to open** the day?

---

- I like the sketch, but I don't want to be able to edit on the calendar. No take a picture or add a picture on the calendar view. Instead there should be an edit button that opens the day view, where you can add pictures. The voice recording should be on the day view, and listening to the correct pronunciation should be on both.

**Answer:**

That's cleaner. The calendar becomes a place to **look back**, and the day view is where you **make changes**. It also means fewer changes to your existing code: `TodayVocabView` keeps its own scrolling and button bar, so it only needs renaming to `DayView`.

**Calendar (main screen, read-only)**
```
┌─────────────────────────────────┐
│ Vocab a Day                 🗺   │
│  <      December 2026      >    │
│ Sun Mon Tue Wed Thu Fri Sat     │
│      1   2   3   4   5   6     │
│  7   8   9  (10) 11  12  13    │ ← (10) today outlined, selected day filled
│ 14  15  16  17  18  19  20     │ ← future greyed
│ ─────────────────────────────── │
│ crepuscular  🔊          [Edit] │ ← 🔊 hear it said correctly
│ adjective. kruh-PUS-kyuh-ler    │
│ meaning…   ▸ More information   │
│ [ photo 1 | photo 2 ] • •       │ ← swipe to look, no X
│ [ map of that day's photos ]    │
│ "Went to the park at dusk…"     │ ← note as plain text, hidden if empty
└─────────────────────────────────┘
```

**Day view (opens when you tap Edit)**
```
┌─────────────────────────────────┐
│ < Back            Dec 10        │
│ crepuscular  🔊                 │
│ adjective. kruh-PUS-kyuh-ler    │
│ meaning…   ▸ More information   │
│ 🎙 Record yourself  ▶ Play       │ ← voice recording, only here
│ [ photo 1 ✕ | photo 2 ✕ ] • •   │ ← X asks "Delete this photo?"
│ [ map of that day's photos ]    │
│ [ note for the day: type… ]     │ ← editable
│─────────────────────────────────│
│ Take a picture     Add a picture│ ← only here
└─────────────────────────────────┘
```

**How it works:**
- **Edit** appears for today and past days, but not for future days, since those can't be tapped anyway. It opens the day view for the **selected** day, and **Back** returns to the calendar with your changes already showing.
- **🔊** (the correct pronunciation) is on both screens. It uses Apple's built-in text-to-speech, so it needs no recordings.
- **🎙 recording**, the **X**, the **note box**, and the **picture buttons** are only on the day view.

**One thing to keep tidy:** both screens show the same word header, photo swiper, and map, just with or without the edit parts. Instead of writing them twice, we'd make them small shared pieces that both screens use. For example, the photo swiper would have an on/off switch for the X. When you add something later, like the example sentence in "More information", it then shows up on both screens automatically.

**One question:** should your **own recording** be playable on the calendar too (just ▶ Play, no record button), or only on the day view? It could be nice to hear yourself when looking back, but it's your call.

---

- My own recording should be playable on the calendar too.

**Answer:**

Got it. Your own recording will be playable on the calendar too.

**On the calendar**, right under the word:
```
crepuscular  🔊          [Edit]
adjective. kruh-PUS-kyuh-ler
▶ My recording                  ← only shows if you've recorded one
```

**On the day view**, the same line plus the record button:
```
🎙 Record yourself   ▶ Play
```

That makes the recording player another shared piece, like the photo swiper: the calendar uses it with play only, and the day view with record + play.

I'd assume **one recording per day**, so recording again replaces the old one. That matches "how did I say the word that day". If you'd rather keep several, say so before we build it.

**The full plan so far, in the order I'd build it:**

1. **Cleanup:** delete the unused code (except `showTime` → becomes the photo time later) and merge to 8 files. Then fix the location bug once you've done the checks.
2. **Multiple photos per day:** the swiper with dots, X with a confirmation, `-1`/`-2` file names, drawing right after upload, a time + location in each corner, the map with all of the day's photos, and the note for the day.
3. **Calendar as home:** read-only, today outlined, future greyed, Edit opens the day view, and the map icon in the corner. This also removes ContentView and Past Days.
4. **Pronunciation:** 🔊 text-to-speech on both screens, and 🎙 your recording (record on the day view, play on both).
5. **"More information" + example sentences** in `words.json`.
6. **50 m rule.**
7. **Vocab test.**
8. **Intro tips + dinosaur.**
9. **Firebase.**

Start with the cleanup from my earlier message whenever you're ready. Send me the repo link when it builds, and I'll check it before we write the steps for #2.

---

- Can I just delete PastDaysView?

**Answer:**

Yes. Only one other place uses `PastDaysView`, so it takes two steps:

1. Delete `PastDaysView.swift`: right-click › **Delete** › **Move to Trash**.
2. In `ContentView.swift`, delete the link to it:
   ```swift
   NavigationLink {
       PastDaysView()
   } label: {
       Text("Past Days")
   }
   ```
   If you skip this step, Xcode shows *"Cannot find 'PastDaysView' in scope"*.

Keep `var date = Date()` in `TodayVocabView`, though. The calendar's **Edit** button will use that later to open any past day.

The catch is that **until the calendar's Edit button exists (step 3), you can't add photos to past days**, because Past Days is the only way in right now. Your existing past photos stay saved and still show in the Calendar and the Map. You just can't add new ones for a while.

If you don't need to add past photos before step 3, deleting it now is fine. Otherwise, leave it until step 3, when it gets deleted anyway.

---

- Help me with the rest of the cleanup, especially with the professor's location code (09-Location LocationManager).

**Answer:**

You've already done most of the cleanup: 8 files, `showTime` is gone, Past Days is gone, and the duplicate `findEntry` in the Calendar is fixed. What's left is the professor's location code plus two small import fixes.

#### 1. Trim `LocationManager` in `Location.swift`
Replace the whole `class LocationManager … { … }` (lines 30–103) with this. It's the same class with only the parts your app uses. Nothing was added or rewritten, only deleted:

```swift
class LocationManager: NSObject, ObservableObject, CLLocationManagerDelegate {

    private let locationManager = CLLocationManager()
    @Published var locationStatus: CLAuthorizationStatus? // permission state, for the console print
    @Published var lastLocation: CLLocation?              // newest location. Camera photos use this

    override init() {
        super.init()
        locationManager.delegate = self
        locationManager.desiredAccuracy = kCLLocationAccuracyBest
        locationManager.requestWhenInUseAuthorization() // permission popup the first time
        locationManager.startUpdatingLocation()
    }

    // turns the permission state into readable text for the console
    var statusString: String {
        guard let status = locationStatus else {
            return "unknown"
        }
        switch status {
        case .notDetermined: return "notDetermined"
        case .authorizedWhenInUse: return "authorizedWhenInUse"
        case .authorizedAlways: return "authorizedAlways"
        case .restricted: return "restricted"
        case .denied: return "denied"
        default: return "unknown"
        }
    }

    func locationManager(_ manager: CLLocationManager, didChangeAuthorization status: CLAuthorizationStatus) {
        locationStatus = status
        print("locationManager didChangeAuthorization", statusString)
    }

    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        guard let location = locations.last else { return }
        lastLocation = location
        print("locationManager didUpdateLocations", location)
    }
}
```

**What was removed, and why it's safe:**

| Removed | What it did in the sample | Used in your app? |
|---|---|---|
| `region`, `delta`, `regionInited` | Moved the sample's map to follow you | No. Your maps make their own region |
| `centerUserLocation()` and its `if !regionInited` block | Centered that map on you once | No |
| `userLatitude`, `userLongitude` | Text versions of your location | No |
| `centerLatitude`, `centerLongitude` | The "lat: / lon:" text on the sample's screen | No |
| the `// let delta = 0.005` comment | Old leftover | No |

**What stays:** `lastLocation`, which your camera photos use, and the two `print`s with `statusString`, which you need to debug the location problem.

**Then, at the top of `Location.swift`,** delete `import MapKit`. It was only there for `MKCoordinateRegion`, which is gone now. `CoreLocation` covers everything left.

Before deleting, you can double-check it yourself: search the whole project for each removed name with **⌘⇧F**, for example `centerLatitude`. Each one should only appear inside `LocationManager`.

#### 2. Remove the extra imports in `PhotoTools.swift`
Around line 207, under `// MARK: - PhotoEditorView`, there's a second copy of:

```swift
import SwiftUI
import UIKit // for UIImage
```

Delete those two lines. The same imports are already at the top of the file, and imports belong only at the top.

#### 3. Optional: `Model.swift`
It has `import SwiftUI` *and* `import Foundation`. The data types only need Foundation, so you can delete `import SwiftUI`. That's only tidiness and changes nothing, so skip it if you like.

#### Test
1. **⌘B** should build with no new errors. The yellow warning on `didChangeAuthorization` is still expected.
2. Run on your phone, open Today, and watch the Xcode console. You should still see `locationManager didChangeAuthorization …` and `didUpdateLocations …`.
3. Take a picture, then add one from the library. The location and map should behave exactly as before.
4. Commit: "Trim LocationManager, remove unused imports".

That finishes step 1's cleanup. Next is the **location bug**. Run the checks from before (Settings permission, camera vs library, the console lines) and tell me what you see, so we can fix it before the multiple-photos step.

---

### Multiple photos per day

- I ran the location checks, they're all working. Ready for step by step: the swiper with dots, X with a confirmation, -1/-2 file names, drawing right after upload, time + location in each corner, the map with all of the day's photos, and the note for the day.

**Answer:**

Here are the steps. They're based on your latest pushed code, with `LocationManager` already trimmed on your machine. Since you're starting fresh, you'll delete the app once at the end, so the old saved data doesn't get in the way.

A quick map of what changes where:

| File | What changes |
|---|---|
| `Model.swift` | New `Photo` type. `DayEntry` gets `photos: [Photo]` and `note` |
| `Location.swift` | `timeFromPhoto` reads the original time from library photos |
| `VocabDocument.swift` | Add/delete photo, save note, find a photo's place name |
| `PhotoTools.swift` | The editor hands back the finished photo instead of saving it itself |
| `MapView.swift` | `DayMap` (all of a day's photos), and the big map gets one pin per photo |
| `TodayVocabView.swift` | Swiper with dots and X, the editor right after upload, the note |
| `CalendarView.swift` | Uses the same swiper (no X) and `DayMap` |

You'll see red errors between steps until everything is changed. **Build after Step 7.**

#### Step 0: Commit first

#### Step 1: `Model.swift`, the `Photo` type and the new `DayEntry`
Replace the whole `DayEntry` section (`struct DayEntry … }` including `locationText`) with:

```swift
// MARK: - Photo

// one photo. A day can have many (DayEntry.photos)
struct Photo: Identifiable, Codable {
    var id = UUID()
    var file: String              // 2026-12-10-1.jpg. The drawing is already baked in
    var time: Date? = nil         // when it was taken. nil = unknown (some screenshots)
    var location: Location? = nil // where it was taken. nil = no location
    var placeName: String? = nil  // "Shanghai, China". Looked up after saving (needs internet)

    // moved here from DayEntry: every photo has its own place now
    var locationText: String? {
        if let placeName { return placeName }
        if let location {
            return String(format: "%.4f, %.4f", location.latitude, location.longitude) // 09-Location uses "%+.6f"
        }
        return nil
        // 1 latitude = 111000m, so 0.0001 latitude is 11.1m. Precise enough
    }

    // 23:59. HH = 24-hour clock (hh would be 12-hour, like 11:59)
    var timeText: String? {
        guard let time else { return nil }
        let formatter = DateFormatter()
        formatter.dateFormat = "HH:mm"
        return formatter.string(from: time)
    }
}

// MARK: - DayEntry

struct DayEntry: Identifiable, Codable {
    var id = UUID()
    var date = Date()
    var word: String = ""      // the vocab word for that day
    var photos: [Photo] = []   // in the order they were added. Empty = no photos yet
    var lastPhotoNumber = 0    // for file names -1, -2, -3... Only goes up, so a number is never reused
    var note: String = ""      // one note for the whole day
}
```

**Why `lastPhotoNumber` instead of counting photos:** say you add 3 photos, so you have `-1`, `-2`, `-3`, and then delete `-2`.
- **Counting** would give photos.count + 1 = 2 + 1 = **3**, and the new photo would be saved as `-3.jpg`, **overwriting** your photo 3.
- **`lastPhotoNumber`** is still 3 (deleting doesn't lower it), so 3 + 1 = **4**, and the new photo gets `-4.jpg`. Nothing is overwritten.

#### Step 2: `Location.swift`, read the original time from a library photo
Add this under `locationFromPhoto`, in the same `// MARK: - PhotoLocation` section. It reads the same metadata, just a different part of it:

```swift
// photo bytes -> when it was taken. nil if the photo doesn't say (some screenshots, downloads)
func timeFromPhoto(data: Data) -> Date? {
    guard let source = CGImageSourceCreateWithData(data as CFData, nil) else { return nil }
    guard let properties = CGImageSourceCopyPropertiesAtIndex(source, 0, nil) as? [String: Any] else { return nil }
    guard let exif = properties[kCGImagePropertyExifDictionary as String] as? [String: Any] else { return nil } // the camera info part (GPS was a different part)
    guard let text = exif[kCGImagePropertyExifDateTimeOriginal as String] as? String else { return nil } // "2026:12:10 15:42:07"

    let formatter = DateFormatter()
    formatter.locale = Locale(identifier: "en_US_POSIX") // read the numbers exactly as written, whatever language the phone is in
    formatter.dateFormat = "yyyy:MM:dd HH:mm:ss"          // EXIF uses colons in the date too, not dashes
    return formatter.date(from: text)
}
```

For example, `"2026:12:10 15:42:07"` becomes Dec 10, 2026 at 15:42:07, which `timeText` then shows as **15:42**.

#### Step 3: `VocabDocument.swift`, saving photos and the note
**Delete** these five functions: `saveImage`, `saveFilteredImage`, `uiImageFor`, `imageFor`, `savePlaceName`. Keep `fileName(for:)` and `wordFor(date:)`.

Then paste this under `updateItem`:

```swift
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
```

**Why search for the photo again by its `id`:** the name lookup takes about a second. If you add a second photo in that time, the entry has changed. Looking the photo up by `id` puts the name on the right photo, and if you deleted it, `firstIndex` returns `nil` and nothing happens.

#### Step 4: `PhotoTools.swift`, the editor hands back the photo
The editor shouldn't save anything by itself anymore. It just gives the finished photo back, the same way `CameraPicker` hands its photo back with `onCapture`. Replace the `PhotoEditorView` struct with:

```swift
// The screen around the drawing canvas, with Cancel and Done buttons
struct PhotoEditorView: View {
    @Environment(\.dismiss) var dismiss // dismiss() closes this screen
    let image: UIImage // the new photo, from TodayVocabView
    let onDone: (UIImage) -> Void // what to do with the finished photo. TodayVocabView decides (like CameraPicker's onCapture)
    @State private var editorModel = MarkupEditorModel() // lets Done reach the drawing (MarkupEditor)

    var body: some View {
        NavigationStack {
            MarkupEditor(image: image, model: editorModel)
                .toolbar {
                    ToolbarItem(placement: .topBarLeading) {
                        Button("Cancel") { dismiss() } // photo is thrown away, nothing saved
                    }
                    ToolbarItem(placement: .topBarTrailing) {
                        Button("Done") {
                            Task { // finishedImage is async (it awaits the drawing)
                                let finished = await editorModel.finishedImage(photo: image) // photo + drawing -> one image (no drawing = just the photo)
                                onDone(finished)
                                dismiss()
                            }
                        }
                        .bold()
                    }
                }
        }
    }
}
```

#### Step 5: `MapView.swift`, `DayMap` and one pin per photo

**5a.** Turn the region math into a function both maps can use. Put this at the top of the file, under the imports. It's your `regionForAllEntries()` body, but it takes the locations as input:

```swift
// a region that fits all these locations. Used by DayMap and AllEntriesMapView
func regionToFit(_ locations: [Location]) -> MKCoordinateRegion {
    if locations.isEmpty { // nothing to show: the whole world
        return MKCoordinateRegion(center: CLLocationCoordinate2D(latitude: 0, longitude: 0),
                                  span: MKCoordinateSpan(latitudeDelta: 180, longitudeDelta: 360))
    }
    let latitudes = locations.map { location in location.latitude }
    let longitudes = locations.map { location in location.longitude }
    let minLat = latitudes.min()!, maxLat = latitudes.max()! // ! is safe, not empty (checked above)
    let minLon = longitudes.min()!, maxLon = longitudes.max()!

    let center = CLLocationCoordinate2D(latitude: (minLat + maxLat) / 2, // halfway between
                                        longitude: (minLon + maxLon) / 2)
    let span = MKCoordinateSpan(latitudeDelta: max((maxLat - minLat) * 1.5, 0.01),   // 1.5 = some space around the edges
                                longitudeDelta: max((maxLon - minLon) * 1.5, 0.01))  // 0.01 = minimum, for a single photo
    return MKCoordinateRegion(center: center, span: span)
}
```

**5b.** Replace `struct EntryMap` with:

```swift
// small map under the photos: a pin for every photo of that day that has a location
// Map(coordinateRegion:annotationItems:) + MapMarker from molab-itp/09-Location ContentView.swift
struct DayMap: View {
    let photos: [Photo]

    var body: some View {
        let locations = photos.compactMap { photo in photo.location } // compactMap = map + throw away the nils
        if !locations.isEmpty { // no photo has a location: show nothing
            Map(coordinateRegion: .constant(regionToFit(locations)), // .constant = fixed, the map stays on the pins
                annotationItems: locations) { location in
                MapMarker(coordinate: location.coordinate)
            }
            .frame(height: 200)
            .clipShape(Circle())
        }
    }
}
```

**`compactMap`** is `map` plus throwing away the `nil`s. For three photos where the middle one has no location: `[A, nil, C]` → `[A, C]`.

**5c.** In `AllEntriesMapView`, replace `entriesWithLocation`, the `Map { … }` and `regionForAllEntries()` like this. Everything else stays the same.

```swift
// one pin on the big map: a photo + the word of its day
struct MapPin: Identifiable {
    let id: UUID
    let photo: Photo
    let word: String
}
```

Put that struct above `struct AllEntriesMapView`. Then, inside `AllEntriesMapView`:

```swift
    // every photo that has a location, from every day
    var pins: [MapPin] {
        var result: [MapPin] = []
        for entry in document.model.items {
            for photo in entry.photos where photo.location != nil { // where = skip photos without a location
                result.append(MapPin(id: photo.id, photo: photo, word: entry.word))
            }
        }
        return result
    }

    var body: some View {
        Map(coordinateRegion: $region, annotationItems: pins) { pin in
            MapAnnotation(coordinate: pin.photo.location!.coordinate) { // ! is safe, pins only has photos with a location
                VStack(spacing: 2) {
                    if let image = document.image(file: pin.photo.file) {
                        image
                            .resizable()
                            .scaledToFill()
                            .frame(width: 50, height: 50)
                            .clipShape(RoundedRectangle(cornerRadius: 8))
                            .overlay(RoundedRectangle(cornerRadius: 8).stroke(.white, lineWidth: 2)) // white border
                            .shadow(radius: 3)
                    }
                    Text(pin.word)
                        .font(.caption2).bold()
                        .padding(.horizontal, 4)
                        .background(.white, in: Capsule())
                }
            }
        }
        .ignoresSafeArea(edges: .bottom)
        .navigationTitle("Map")
        .onAppear { region = regionToFit(pins.map { pin in pin.photo.location! }) } // zoom so all photos fit
    }
```

Then delete the old `regionForAllEntries()` function. `regionToFit` replaces it.

**Why `MapPin`:** a `Photo` doesn't know its day's word, because the word is stored in `DayEntry`. The pin carries both together.

#### Step 6: `TodayVocabView.swift`, the swiper, upload → draw, and the note

**6a.** Replace everything from `@State private var selectedItem` down to the end of the file with:

```swift
    @State private var selectedItem: PhotosPickerItem? // not a picture yet. Just a reference to a photo in the library.
    @State private var showCamera = false
    @State private var cameraPhoto: NewPhoto? // photo from the camera, waiting for the camera to close
    @State private var newPhoto: NewPhoto?    // not nil = the drawing editor is open for this photo
    @State private var note = ""              // what's in the note box
    @FocusState private var noteFocused: Bool // true while the keyboard is up for the note
    @StateObject var locationManager = LocationManager() // from 09-Location. Starts the gps when this screen opens
    var todayEntry: DayEntry? { document.model.findEntry(date: date) } // this day's saved entry, nil = nothing yet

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

                // the day's photos. Swipe if there's more than one
                if let entry = todayEntry, !entry.photos.isEmpty {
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
                DayMap(photos: todayEntry?.photos ?? [])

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
        .onAppear { note = todayEntry?.note ?? "" } // load the saved note when the screen opens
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
        .navigationTitle("The day to remember")
        // onDismiss runs AFTER the camera has fully closed. Two full screens can't open at the same time,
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
                                time: timeFromPhoto(data: data),         // original time stored in the photo
                                location: locationFromPhoto(data: data)) // gps stored in the photo
            selectedItem = nil // so picking the same photo again still counts as a change
        }
    }

    // camera photo -> waits in cameraPhoto until the camera closes (see onDismiss above)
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

// swipe left and right through a day's photos, dots underneath, like an Instagram post
// TabView + .page style: https://developer.apple.com/documentation/swiftui/pagetabviewstyle
// confirmationDialog: https://developer.apple.com/documentation/swiftui/view/confirmationdialog(_:ispresented:titlevisibility:actions:)
struct PhotoSwiper: View {
    @Environment(VocabDocument.self) var document
    let photos: [Photo]
    var onDelete: ((Photo) -> Void)? = nil // nil = no X (calendar). The day view passes what to do on delete

    @State private var photoToDelete: Photo?          // which photo's X was pressed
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
```

**6b.** Keep `#Preview` at the very bottom as it was.

**The new ideas here:**
- **`fullScreenCover(item:)`** opens when `newPhoto` gets a value, passes that value in (`photo in`), and sets it back to `nil` when it closes. That's how the editor knows *which* photo it's editing.
- **Camera → editor:** iOS can't open a second full screen while the first is still closing. So the camera's photo waits in `cameraPhoto`, and `onDismiss` (which runs once the camera is fully gone) moves it into `newPhoto`, which opens the editor.
- **`onDelete: ((Photo) -> Void)? = nil`** is an *optional function*. The day view passes one, so the X shows. The calendar passes nothing, so `onDelete != nil` is false and there's no X. That's one view with an on/off switch.
- **`@FocusState`** is `true` while the note box has the keyboard. Setting it to `false` closes the keyboard.

#### Step 7: `CalendarView.swift`, the same swiper without the X
Replace the `// big photo of the tapped day…` block and the `// map under the photo…` block with:

```swift
            // the day's photos, swipeable. No onDelete = no X here
            if let entry, !entry.photos.isEmpty {
                PhotoSwiper(photos: entry.photos)
            }

            // pins for all of that day's photos
            DayMap(photos: entry?.photos ?? [])
```

The calendar squares need no changes: `imageFor(date:)` now gives the day's **first** photo.

**Now build with ⌘B.** If there's an error, send it to me.

#### Step 8: Delete the app, then test
Delete **VocabADay** from your phone (and the simulator) once, so the old `vocab.json` with one photo per day is gone. Then run it:

1. **Take a picture.** The editor should open right away. Draw something and press **Done**. The photo should show with the place and time (like **15:42**) in the bottom-right corner, and the map below.
2. **Add a picture** from the library, and press **Done** without drawing. Now there are 2 dots, so swipe between them. The library photo should show its **original** time, not the time you added it.
3. **Add one more, but press Cancel** in the editor. Nothing should be added.
4. **Map:** with photos from different places, all the pins should fit on the small map.
5. **X** on one photo → "Delete this photo?" → **Delete Photo**. It should disappear. Then add a new photo and check that it doesn't replace another one (the file name skips the deleted number).
6. **Note:** type something. Drag down or tap **Done** to close the keyboard. Go back and open the screen again, and the note should still be there.
7. **Calendar:** today's square shows the first photo. Below it, you should be able to swipe the photos (no X) and see the map.
8. **Big Map:** one pin per photo.

#### Step 9: Commit
Something like "Multiple photos per day, draw on upload, delete with confirmation, time + place on each photo, day note".

If anything looks off, like the editor not opening after the library picker, the dots not showing, or the keyboard covering the note, tell me what happens and I'll help you fix it. Next on the list is step 3, the calendar as the home screen.

---

### Calendar as the home screen

- Next step (calendar as the home screen, Edit button opens the day view).

**Answer:**

Step 3 is the **calendar as the home screen**. I checked your latest push: you already added the read-only note to the Calendar, nice. It's currently outside the `VStack`, and the new Calendar code below puts it in the right place.

What this step does:
- The app opens straight onto the calendar, with **today selected**. The menu (`ContentView`) is gone.
- **Today is outlined**, the **selected day is tinted**, and future days (and days before Nov 1) are **greyed out and can't be tapped**.
- The **<** and **>** arrows stop at November 2026 and at the current month.
- Below the grid you see the selected day, read-only (word, photos, map, note), with an **Edit** button that opens the day view.
- The **map icon** in the top-right corner opens the big Map.

#### Step 0: Commit first

#### Step 1: Rename `TodayVocabView` → `DayView`
It now shows any day, not just today.

1. In `TodayVocabView.swift`, right-click the name in `struct TodayVocabView` › **Refactor › Rename…**, and type `DayView`. Xcode renames it **everywhere** it's used (ContentView, the `#Preview`), and should also offer to rename the file. If it doesn't, rename the file in the sidebar to `DayView.swift`.
2. Optional: rename `todayWord` → `dayWord` and `todayEntry` → `dayEntry` the same way.
3. The title: `"The day to remember"` shows on every day. You could show the date instead:
   ```swift
   .navigationTitle(date.formatted(.dateTime.month(.abbreviated).day())) // "Dec 10"
   ```
   That's your call. Keep your title if you like it.
4. Update the comment on `var date = Date()`, since Past Days is gone. For example: `// which day this screen shows. The calendar's Edit button passes the selected day`.

#### Step 2: Share the word header
The calendar shows the same word, pronunciation, meaning and "Where it comes from" as the day view. So we move that part into its own small view, which both screens use. When you add the 🔊 button and the example sentence later, you'll only have to change it in one place.

**2a.** At the bottom of `DayView.swift` (above `#Preview`), add:

```swift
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
```

**2b.** In `DayView`'s `body`, delete the lines from `Text(todayWord.word)` down to the end of the `DisclosureGroup { … }`, and put this in their place:

```swift
WordHeader(word: todayWord) // word, pronunciation, meaning, where it comes from
```

The photo hint (`Text("\(todayWord.photoHint)")`) stays in `DayView` only. It's advice for taking photos, which only happens there.

#### Step 3: `CalendarView.swift`, the new home screen
Replace the whole `struct CalendarView { … }` with this (keep the source comments at the top of the file and the `#Preview`):

```swift
struct CalendarView: View {
    @Environment(VocabDocument.self) var document
    @State private var selectedDate = Date.now // the tapped day. Starts on today. Its month is the month we show

    let calendar = Calendar.current
    let columns = [
        GridItem(.flexible()), // GridItem = one column or row in a grid
        GridItem(.flexible()), // .flexible() = can expand or shrink to share available space
        GridItem(.flexible()),
        GridItem(.flexible()),
        GridItem(.flexible()),
        GridItem(.flexible()),
        GridItem(.flexible())
    ] // 7 columns = 7 weekdays

    var body: some View {
        let monthStart = calendar.dateInterval(of: .month, for: selectedDate)!.start // first moment of the selected month
        let dayCount = calendar.range(of: .day, in: .month, for: selectedDate)!.count // number of days in the month
        let blanks = calendar.component(.weekday, from: monthStart) - 1 // empty cells before day 1
        let entry = document.model.findEntry(date: selectedDate) // selected day's entry, nil = nothing saved that day
        // isDate(_:equalTo:toGranularity: .month) = "same month and year?"
        let isFirstMonth = calendar.isDate(selectedDate, equalTo: document.startDate, toGranularity: .month) // November 2026
        let isThisMonth = calendar.isDate(selectedDate, equalTo: Date(), toGranularity: .month)

        ScrollView { // whole page scrolls
            VStack(spacing: 12) {
                HStack { // < December 2026 >
                    Button("<") { moveMonth(by: -1) }
                        .disabled(isFirstMonth) // no months before the word list starts
                    Spacer()
                    Text(selectedDate.formatted(.dateTime.month(.wide).year())).font(.title2).bold()
                    Spacer()
                    Button(">") { moveMonth(by: 1) }
                        .disabled(isThisMonth) // no future months
                }

                LazyVGrid(columns: columns) {
                    ForEach(calendar.shortWeekdaySymbols, id: \.self) { name in
                        Text(name).font(.caption).foregroundStyle(.gray)
                    }
                    ForEach(-blanks..<dayCount, id: \.self) { n in // -2, -1, 0, 1, ... 30
                        if n < 0 {
                            Color.clear // blank cell before day 1
                        } else {
                            let day = calendar.date(byAdding: .day, value: n, to: monthStart)! // Dec 1 + n
                            let isToday = calendar.isDateInToday(day)
                            let isSelected = calendar.isDate(day, inSameDayAs: selectedDate)
                            let canPick = canSelect(day) // false for future days and days before Nov 1

                            Color.green.opacity(0.15)
                                .frame(height: 44)
                                .overlay { document.imageFor(date: day)?.resizable().scaledToFill() } // first photo of the day
                                .overlay { if isSelected { Color.blue.opacity(0.35) } } // selected = blue tint over the photo
                                .overlay { Text("\(n + 1)").bold().foregroundStyle(.white).shadow(radius: 2) } // day number on top
                                .clipped() // cut off the part of the photo outside the square
                                .overlay { // today = outline. After .clipped so the line isn't cut off
                                    if isToday {
                                        RoundedRectangle(cornerRadius: 4).strokeBorder(.blue, lineWidth: 3)
                                    }
                                }
                                .opacity(canPick ? 1 : 0.3) // greyed out if you can't pick it
                                .onTapGesture {
                                    if canPick { selectedDate = day }
                                }
                        }
                    }
                }

                // the selected day, read-only
                HStack {
                    Text(selectedDate.formatted(.dateTime.weekday(.wide).month(.abbreviated).day())) // Wednesday, Dec 10
                        .font(.headline)
                    Spacer()
                    NavigationLink("Edit") {
                        DayView(date: selectedDate) // the editable day view for this day
                    }
                    .buttonStyle(.bordered)
                }

                WordHeader(word: document.wordFor(date: selectedDate)) // same header as DayView

                // the day's photos, swipeable. No onDelete = no X here
                if let entry, !entry.photos.isEmpty {
                    PhotoSwiper(photos: entry.photos)
                }

                // pins for all of that day's photos. Nothing if none has a location
                DayMap(photos: entry?.photos ?? [])

                // the day's note, read-only. Hidden if there's no note
                if let entry, !entry.note.isEmpty {
                    Text(entry.note)
                        .frame(maxWidth: .infinity, alignment: .leading) // left-aligned, full width
                }
            }
            .padding()
        }
        .navigationTitle("Vocab a Day")
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                NavigationLink {
                    AllEntriesMapView() // the big map of every photo
                } label: {
                    Image(systemName: "map") // SF Symbol, map icon
                }
            }
        }
    }

    // can this day be tapped? Only from Nov 1 (first word) to today
    func canSelect(_ day: Date) -> Bool {
        let first = calendar.startOfDay(for: document.startDate) // Nov 1, 00:00
        let today = calendar.startOfDay(for: Date())             // today, 00:00
        let thisDay = calendar.startOfDay(for: day)
        return thisDay >= first && thisDay <= today
    }

    // < and > : same day number in the next/previous month, but never outside Nov 1 ... today
    func moveMonth(by value: Int) {
        let moved = calendar.date(byAdding: .month, value: value, to: selectedDate)!
        selectedDate = min(max(moved, document.startDate), Date()) // max = not before Nov 1, min = not after today
    }
}
```

**How `min(max(…))` keeps the selected day valid.** `max` picks the later of two dates, so it pushes anything before Nov 1 up to Nov 1. `min` picks the earlier one, so it pulls anything after today back to today.

- Selected **Nov 30**, press **>**: moved = Dec 30. Then `max(Dec 30, Nov 1)` = Dec 30, and `min(Dec 30, Dec 10)` = **Dec 10**. You land on today instead of a future day.
- Selected **Dec 10**, press **<**: moved = Nov 10. Then `max(Nov 10, Nov 1)` = Nov 10, and `min(Nov 10, Dec 10)` = **Nov 10**. Nothing to fix.
- On **November**, **<** is disabled, and on **December**, **>** is disabled, so you can't get further than that.

**Why `startOfDay` in `canSelect`:** `Date()` is *right now*, for example Dec 10 at 16:50. Today's calendar square is Dec 10 at 00:00, which is earlier, so it would pass `<= today` anyway. But Nov 1 as `startDate` and Nov 1 in the grid could differ by a few hours depending on how each was made. Setting all three to midnight compares **days**, not times.

#### Step 4: `VocabADayApp.swift`, open on the calendar
Replace `ContentView()` inside `WindowGroup` with:

```swift
NavigationStack { // needed so Edit and the map icon can open new screens
    CalendarView()
}
.environment(document)
```

Then **delete** the whole `struct ContentView { … }` and change the `#Preview` at the bottom to:

```swift
#Preview {
    NavigationStack {
        CalendarView()
    }
    .environment(VocabDocument())
}
```

You can also delete the `#Preview` inside `CalendarView.swift` now, since it's the same as this one.

**⌘B** to build.

#### Step 5: Test
1. The app opens on the **calendar**, with today outlined and tinted, and today's word, photos, map and note below.
2. **Tomorrow and later** are faded, and tapping them does nothing. **>** is greyed out.
3. Tap a **past day**. It gets tinted, today keeps its outline, and the bottom half switches to that day's word and photos.
4. **<** goes to November and then greys out. **>** brings you back.
5. Select a past day, tap **Edit**, add a photo and type a note, then go **Back**. The calendar should show the new photo in that square and below, with the note.
6. On today, **Edit** should work exactly like Today's Vocab did before.
7. The **map icon** opens the big Map.

#### Step 6: Commit
Something like "Calendar is the home screen, Edit opens the day view, shared WordHeader".

Next is step 4, **pronunciation**: the 🔊 button goes into `WordHeader`, so it shows up on both screens at once, and the 🎙 recording goes on the day view.

---

### Pronunciation

- What's the next step? (pronunciation)

  Base the recorder on Recorder.swift and PlaybackView.swift from molab-itp/10-SpeakUp, without the transcribing part. For hearing the word, use AVSpeechSynthesizer (Apple's text-to-speech).

**Answer:**

Step 4 is **pronunciation**:
- **🔊** next to the word, on both the Calendar and the day view. Apple's built-in voice says the word, so no recordings are needed.
- **🎙 Record yourself** on the day view only. It's one recording per day, and recording again replaces it.
- **▶ My recording** on both screens, but only when that day has a recording.

The recorder is based on **10-SpeakUp**'s `Recorder.swift` (the class sample), without its transcribing part. Everything goes into `DayView.swift`, next to `WordHeader` and `PhotoSwiper`, so no new files.

#### Step 0: Commit first

#### Step 1: Microphone permission
Blue project icon › **VocabADay** target › **Info** › **+** › **Privacy - Microphone Usage Description**, with a value like `Records you saying the word`.

10-SpeakUp also asks for Speech Recognition permission, but that's only for transcribing, which we're skipping.

#### Step 2: `Model.swift`, where the recording is saved
In `DayEntry`, add under `note`:

```swift
    var recordingFile: String? = nil // 2026-12-10-voice.m4a. nil = no recording yet
```

**Why this one is optional (`?`), when `note` and `lastPhotoNumber` aren't:** your phone already has a saved `vocab.json` without this key. When the decoder can't find a key:
- for an **optional** property it uses `nil`, and everything loads fine;
- for a **non-optional** one (even with `= ""`), it **fails**, and the whole file doesn't load. The default value only applies when *you* create a `DayEntry`, not when one is decoded from JSON.

It worked last time only because you deleted the app. With `?`, you don't need to delete it this time.

#### Step 3: `VocabDocument.swift`, saving the recording
Add these under `saveNote`:

```swift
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
```

#### Step 4: `DayView.swift`, sound, 🔊 and the recorder

**4a.** At the top, add `import AVFoundation` under `import PhotosUI`. AVFoundation is Apple's framework for audio and video. It has the speaking voice, the recorder and the player.

**4b.** Add this function above `// MARK: - WordHeader`:

```swift
// MARK: - Sound

// play through the loudspeaker, even when the phone's silent switch is on
// (by default iOS mutes app sounds on silent, so 🔊 would seem broken)
func useSpeaker() {
    try? AVAudioSession.sharedInstance().setCategory(.playback)
    try? AVAudioSession.sharedInstance().setActive(true)
}
```

**4c.** In `WordHeader`, add the voice and the 🔊 button. Add this property under `let word: Word`:

```swift
    @State private var synthesizer = AVSpeechSynthesizer() // kept in @State, or it gets thrown away mid-word and goes silent
```

Replace the `Text(word.word) … .bold()` lines with:

```swift
            HStack {
                Text(word.word) // lowercase, like a dictionary entry
                    .font(.largeTitle)
                    .bold()
                Button {
                    say(word.word)
                } label: {
                    Image(systemName: "speaker.wave.2.fill") // 🔊
                        .font(.title2)
                }
            }
```

And add this function inside `WordHeader`, under `body`:

```swift
    // text-to-speech: Apple's built-in voice says the word
    // https://developer.apple.com/documentation/avfaudio/avspeechsynthesizer
    func say(_ text: String) {
        useSpeaker()
        let utterance = AVSpeechUtterance(string: text) // what to say
        utterance.voice = AVSpeechSynthesisVoice(language: "en-US") // American English voice
        utterance.rate = 0.4 // 0 = slowest, 0.5 = normal, 1 = fastest. A bit slower so you hear each sound
        synthesizer.speak(utterance)
    }
```

**4d.** At the bottom of the file (above `#Preview`), add the recorder and the row with the buttons:

```swift
// MARK: - Recorder

// based on Recorder.swift from molab-itp/10-SpeakUp (Paul Hudson), without the transcribing part
class Recorder: ObservableObject {
    @Published var isRecording = false
    @Published var errorMessage = ""
    private var audioRecorder: AVAudioRecorder? // kept here, or it would stop as soon as start() ends

    func start(fileName: String) async {
        // ask for the microphone the first time (text from Step 1)
        // the sample uses AVAudioSession.requestRecordPermission, which is deprecated since iOS 17
        guard await AVAudioApplication.requestRecordPermission() else {
            errorMessage = "Allow the microphone in Settings to record."
            return
        }
        // same settings as the sample: .m4a file, 44100 samples per second (CD quality), 1 channel (mono)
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

// 🎙 record (day view only) + ▶ play my recording (day view and calendar)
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
```

**Why `await` for the permission:** the first time, iOS shows a popup and waits for you to tap Allow or Don't Allow. `await` pauses `start` until you answer, without freezing the app. That's also why the Record button wraps it in `Task { }`.

#### Step 5: Put `VoiceRow` on both screens

**In `DayView`**, right under `WordHeader(word: todayWord)`:

```swift
VoiceRow(date: date, canRecord: true) // 🎙 record + ▶ play
```

**In `CalendarView`**, right under `WordHeader(word: document.wordFor(date: selectedDate))`:

```swift
VoiceRow(date: selectedDate) // ▶ play only. Hidden if that day has no recording
```

**⌘B** to build.

#### Step 6: Test
1. On the calendar, tap **🔊**. The word should be spoken slowly. Try it with the silent switch **on** too, and it should still play.
2. **Edit** › **Record yourself**. Allow the microphone the first time, say the word, then press **Stop**. **▶ My recording** should appear, and you should hear yourself **out loud**, not quietly from the top speaker.
3. Record again and play. You should only hear the **new** recording.
4. Go **Back**. The calendar should show **▶ My recording** for that day, play only, no record button.
5. Tap a day with no recording. The row shouldn't be there at all.
6. Your existing photos and notes should still be there, without deleting the app (thanks to `recordingFile: String?`).

The simulator uses your Mac's microphone, so recording works there too. 🔊 works in the simulator as well.

#### Step 7: Commit
Something like "Pronunciation: text-to-speech on both screens, record + play my voice".

**A possible fun extra for later:** 10-SpeakUp's transcribing part (`SFSpeechRecognizer`) could listen to your recording and check whether it **heard the right word**, so you'd see "✓ crepuscular" if you pronounced it well. Only if there's time.

Next is step 5: **"More information" + example sentences** in `words.json`. I can write the 90 sentences for you to check.

---

- When I'm wearing my AirPods, how does that work?

**Answer:**

It mostly just works, with one difference between **listening** and **recording**.

**Listening (🔊 and ▶ My recording) → plays in your AirPods.**
`useSpeaker()` sets the category to `.playback`, which tells iOS "this is real audio, play it even on silent". It doesn't force the loudspeaker. iOS sends the sound wherever audio is currently going, so with AirPods connected, you hear it in your AirPods, and without them, from the phone. The name `useSpeaker` is a bit misleading, so you could rename it to `usePlayback`.

**Recording (🎙) → uses the iPhone's microphone, not the AirPods' mic.**
While recording, the category is `.playAndRecord`. That category only uses Bluetooth devices if you explicitly allow them with an option (the one for Bluetooth headset microphones). We didn't add it, so iOS records from the phone's built-in mic, even with AirPods in.

After you press Stop, **▶ My recording** calls `useSpeaker()` again, which switches back to `.playback`, so the playback goes to your AirPods again.

**Is that what you want?** I'd keep it this way. When iOS uses the AirPods mic, it switches into **phone-call mode**, which is designed for voice calls, not recordings: the recording sounds muffled and low quality (like a phone call), and anything else playing through the AirPods drops to the same call quality. For checking how you pronounce a word, the clearer phone mic is better. Just hold the phone near your mouth like a voice memo.

If you'd still rather record through the AirPods, say so and I'll show you the option to add. It's one change in `setCategory`.

---

- (screenshot) Type 'Recorder' does not conform to protocol, Initializer 'init(wrappedValue:)' is not available due to missing import of defining module 'Combine'.

**Answer:**

The error is cut off, but it's **"missing import of defining module 'Combine'"**. It's the same thing you hit with `LocationManager`, which is why `Location.swift` has `import Combine` at the top.

`Recorder` uses `ObservableObject` and `@Published`, and those come from **Combine**, the older framework behind them. `Location.swift` imports it, but `DayView.swift` doesn't, and each file needs its own imports.

**Fix:** at the top of `DayView.swift`, add:

```swift
import Combine // ObservableObject and @Published live here (for Recorder)
```

So the top of the file reads:

```swift
import SwiftUI
import PhotosUI // photosPicker is here
import AVFoundation // speaking voice, recorder, player
import Combine // ObservableObject and @Published live here (for Recorder)
```

All three errors come from this one missing line:
- **"Type 'Recorder' does not conform to protocol"**: without Combine, Swift doesn't know what `ObservableObject` is, so `Recorder` can't be one.
- **The two `init(wrappedValue:)` errors** are the two `@Published` lines (`isRecording`, `errorMessage`), since `@Published` comes from Combine too.

**⌘B** again and they should all disappear.

---

- The recording sounds so bad, like AI. Is there any other better way?

**Answer:**

I'm assuming you mean the **🔊 voice** (the text-to-speech) sounding robotic, not your own recording. If it's your own recording that sounds bad, tell me, because that's a different fix.

You have three options, from quickest to most natural:

**1. Use a better built-in voice (quickest, about 10 minutes)**
The default `en-US` voice is the basic, small one. iPhones also have **Enhanced** and **Premium** voices that sound much more natural, but they have to be downloaded first:

- On your phone: **Settings › Accessibility › Spoken Content › Voices › English**, and download one marked **Premium**, like *Ava* or *Zoe*.
- In `say(_:)`, pick the best voice that's installed instead of the default:

```swift
// all American English voices installed on this phone
let voices = AVSpeechSynthesisVoice.speechVoices().filter { voice in voice.language == "en-US" }
// best one available: premium, then enhanced, then the basic default
utterance.voice = voices.first { voice in voice.quality == .premium }
    ?? voices.first { voice in voice.quality == .enhanced }
    ?? AVSpeechSynthesisVoice(language: "en-US")
```

Also try `rate` at **0.45 or 0.5**, since slowing it down makes it sound more robotic. The downside is that it only sounds good on phones where someone downloaded a better voice. Everyone else still gets the basic one. (Siri's own voices aren't available to apps.)

**2. Real human recordings, packed into the app (most natural)**
Download a real person saying each word, add the 90 audio files to the app like `words.json`, and play them with `AVAudioPlayer`, the same player as "My recording".
- **Where to get them:** many words have free recordings on **Wiktionary** (also available through the free dictionary API at dictionaryapi.dev). They're under a Creative Commons license, so you'd credit Wiktionary in the app or your README.
- **Catch:** not every word will have one. Rarer words like *sonder* or *halation* may be missing, so for those you'd fall back to option 1.
- **Or record them yourself**, or ask a friend who's a native speaker. 90 words is about 15 minutes of recording, and then every word sounds natural and consistent.

**3. Generate them once with a high-quality AI voice service**
Services like ElevenLabs sound close to human. You'd generate the 90 files once and pack them in the app, the same way as option 2. Check the service's terms for using the audio in an app.

**My suggestion:** do **option 1 now**, since it's a quick improvement, and if there's time, **option 2** for the final version. Hearing a real person matches what the app is for, and it pairs nicely with "My recording": a real voice to compare yourself against.

Which way do you want to go?

---

- I'll go with real human recordings. I tried Zoe, but that still sounds robotic. If the word doesn't have a human recording, use Apple's own voice.

  Get the recordings from Wikimedia Commons (Wiktionary and Lingua Libre, Creative Commons), and credit them in CREDITS.txt.

**Answer:**

I couldn't download the recordings from here, because this workspace isn't allowed to reach the dictionary site. So I wrote **`download_pronunciations.py`**, which does it on your Mac in about a minute. I tested it with fake data, but not against the real site. It goes through your `words.json`, downloads a real person saying each word (preferring American English), saves them as `word-1.mp3`, `word-2.mp3` and so on (named by the word's `id`), and writes a `CREDITS.txt`. At the end it lists which words had no recording.

#### Step 0: Commit first

#### Step 1: Download the recordings
1. Put `download_pronunciations.py` in your **`FinalProject`** folder, **not** inside the app folder with the Swift files. Xcode adds everything in the app folder to the app, and the script doesn't belong there.
2. Open **Terminal**, type `cd ` (with a space), drag the `FinalProject` folder into the Terminal window, and press Enter.
3. Run:
   ```
   python3 download_pronunciations.py VocabADay/VocabADay/VocabADay/words.json
   ```
4. You'll see `ok` or `missing` for each word, and a new **`pronunciations`** folder with the mp3s and `CREDITS.txt`.

If you see an SSL or certificate error, send it to me.

#### Step 2: Listen before adding them
Play a few in Finder (select a file and press Space). Two things to check:
- **`diffuse` (`word-5.mp3`)**: the adjective is "dih-**FYOOS**", but the verb is "dih-**FYOOZ**". The recording might be the verb.
- Wiktionary recordings are made by volunteers, so the quality varies. If one sounds bad, just delete it, and the app will use Apple's voice for that word.

#### Step 3: Add them to the app
Drag the **mp3 files** (not `CREDITS.txt`) into the `VocabADay` app folder in Xcode, where `words.json` is. You can put them in a subfolder like `Pronunciations` to keep the sidebar tidy. Tick **Copy items if needed** and the **VocabADay** target.

#### Step 4: `DayView.swift`, play the recording, with Apple's voice as a backup
In `WordHeader`, add a player under the `synthesizer` line:

```swift
    @State private var player: AVAudioPlayer? // for the human recording. Kept here, or it stops right away
```

Change the 🔊 button to pass the whole word, so we can use its `id`:

```swift
                Button {
                    say(word)
                } label: {
```

And replace `say(_:)` with:

```swift
    // 🔊 a real person saying the word (Wiktionary recording, packed in the app)
    // if this word has no recording, Apple's text-to-speech voice says it instead
    func say(_ word: Word) {
        useSpeaker()
        // word-18.mp3 for id 18. nil if that file isn't in the app
        if let url = Bundle.main.url(forResource: "word-\(word.id)", withExtension: "mp3"),
           let recording = try? AVAudioPlayer(contentsOf: url) {
            player = recording
            player?.play()
            return // done, skip Apple's voice
        }
        // no recording: Apple's voice
        let utterance = AVSpeechUtterance(string: word.word) // what to say
        utterance.voice = AVSpeechSynthesisVoice(language: "en-US") // American English voice
        utterance.rate = 0.45 // 0.5 = normal speed
        synthesizer.speak(utterance)
    }
```

**Why the files are named by `id`, not the word:** words like *façade* and *flâneur* have accents, and the same accented letter can be stored in two different ways inside a file name. That can make `Bundle.main.url` miss the file even though it's there. Numbers can't have that problem.

`Bundle.main.url(forResource:)` is the same lookup you used for `words.json` in `loadBundleJSON`.

#### Step 5: Credit the recordings
The recordings are Creative Commons, which means you're free to use them as long as you give credit. Copy `CREDITS.txt` into your `FinalProject` folder, next to the README, and add a line to your README:

> Pronunciation recordings from Wiktionary / Wikimedia Commons (via dictionaryapi.dev), Creative Commons licensed. See CREDITS.txt.

#### Step 6: Test and commit
1. Tap 🔊 on a few words. You should hear a real person.
2. Tap 🔊 on a word from the **missing** list. You should hear Apple's voice instead.
3. Commit, for example: "Human pronunciation recordings with Apple's voice as a backup". The mp3s are small (around 10–30 KB each), so it's fine to commit them.

Send me the missing list when the script finishes. If it's only a few words, you could record those yourself, or ask a friend, and name them the same way (`word-<id>.mp3`). Then every word would have a real voice.

---

- (script output) failed: HTTP Error 404: Not Found / missing

**Answer:**

The script worked. The problem is the dictionary site's audio files:
- **"failed … 404"** means the dictionary knew which recording belongs to the word, but its own copy of the file is gone. Its audio links are broken.
- **"missing"** means it had no recording for that word at all.

The recordings themselves still exist on **Wikimedia Commons**, where Wiktionary actually stores them. It also has thousands of extra recordings from **Lingua Libre**, a project where volunteers record words, so more of your words should be found there. I'll rewrite the script to get them from there directly.

I rewrote the script, and the new `download_pronunciations.py` skips the dictionary site completely.

**What it does now:**
1. It searches **Wikimedia Commons** for English audio files named after each word: `En-us-gloaming.ogg` from Wiktionary, or `LL-Q1860 (eng)-…-gloaming.wav` from Lingua Libre.
2. It picks the best match: **American English first**, then Lingua Libre English, then other English (UK, Australia…). It only accepts files for *exactly* that word, so `gloamings` or a German recording won't sneak in.
3. Commons keeps its recordings as `.ogg` or `.wav`, but it also makes an **mp3 copy** of each one. The script downloads that copy, since mp3 plays on every iPhone.
4. `CREDITS.txt` now includes each recording's **author** and **license**, which is the information Creative Commons requires you to credit.

I tested its logic with fake data (American chosen over British, wrong words skipped), but I can't test it against the real Commons from here, since this workspace can't reach it.

**To run it:**
1. Delete the old `pronunciations` folder in `FinalProject`.
2. Replace `download_pronunciations.py` with the new version.
3. Run the same command as before:
   ```
   python3 download_pronunciations.py VocabADay/VocabADay/VocabADay/words.json
   ```

It's slower this time, about 2 minutes for all 90 words, because it waits half a second between words so it doesn't overload Wikimedia. Your list stopped at word 49, so let it run until the end, where it prints **"__ downloaded, __ missing"**.

Then paste me the summary. If there are `error` lines (not just `missing`), send those too, so I can see what went wrong. Steps 2–6 from before (listen, add to Xcode, the Swift change, credits) stay the same.

---

- (script output) error: HTTP Error 429: Too many requests

**Answer:**

Good news: **it works**. `crepuscular`, `gloaming`, `murky` and `wistful` downloaded, and `wistful` came from Lingua Libre, so that source works too. The errors are **"429 Too Many Requests"**: Wikimedia saying the script was asking too fast. Those words weren't really missing, they were just turned away.

The new `download_pronunciations.py` (version 3) fixes that:
- **Waits and tries again** when it gets a 429, up to 6 times, waiting longer each time (10 s, 20 s, 40 s…), or exactly as long as Wikimedia says to wait.
- **Goes slower:** one word every 2 seconds instead of every half second.
- **Can be run again:** words that are already downloaded are skipped (shown as `have`). If it gets stopped halfway, just run it again and it continues where it left off.

I tested the waiting and the rerun with fake data.

**To run it:**
1. Delete the old `pronunciations` folder (the 4 files in it have no credits saved, so they'll be downloaded again).
2. Replace the script with version 3.
3. Optional, but helps: open the script, and on line 27 put your email between the quotes: `CONTACT = "you@example.com"`. Wikimedia asks scripts to say who's running them, and is more patient with ones that include contact info.
4. Run the same command:
   ```
   python3 download_pronunciations.py VocabADay/VocabADay/VocabADay/words.json
   ```

It takes **at least 3–4 minutes** (90 words × 2 seconds, plus any waiting). Lines like `(too many requests, waiting 20 s...)` are normal, so let it keep going.

When it finishes, paste me the last lines (**"__ downloaded, __ missing"** and the missing list). If many words still end in `error`, wait 10 minutes and run it again. It skips the ones it already has.

---

- Working perfectly so far. While I wait, what can I do?

**Answer:**

It's working well. Most words are coming from Lingua Libre (all the "Vealhurl" ones), which is why far more are found this time.

**Things you can do while it runs:**

1. **Make the Swift change (Step 4 from before).** You don't need the files for this. Add the `player` to `WordHeader`, change the button to `say(word)`, and replace `say(_:)`. Then build and tap 🔊. Since there are no mp3s in the app yet, every word will use Apple's voice. That's actually a good test that the backup works.

2. **Make a folder for the files in Xcode.** Right-click the `VocabADay` app folder › **New Folder**, and name it `Pronunciations`, so the files have a home when they're ready.

3. **Add the credit line to your README** (Step 5 from before).

4. **Listen to the ones already downloaded.** Open the `pronunciations` folder in Finder, select a file and press **Space** to play it. Things to check:
   - **`word-5.mp3` (diffuse):** should sound like "dih-**FYOOS**" (adjective), not "dih-**FYOOZ**" (verb).
   - **`word-40.mp3` (thoroughfare)** is Australian, and **`word-44.mp3` (lichen)** is British. Both are fine, just not American. Lichen is "LY-ken" in both, so it's probably fine. Keep them unless they bother you.
   - Delete any that sound bad, are too quiet, or say a different word. The app falls back to Apple's voice for those.

5. **Commit what you have so far** (the Swift change and the README line), so the mp3s can be their own commit afterwards.

When it finishes, paste the summary, especially the missing list. In the meantime, if you want, I can start **step 5** and write the 90 example sentences for "More information", so they're ready for you to check.

---

- 86 downloaded, 4 missing: sonder, murmuration, viridian, saudade. (repo link)

**Answer:**

86 out of 90 is a great result. But I found one problem in your repo: **the mp3s aren't inside the app yet**, so 🔊 will still use Apple's voice for every word.

They're in `FinalProject/VocabADay/VocabADay/pronunciations`. That's the folder that holds `VocabADay.xcodeproj`, one level **above** the app folder. Xcode only packs files from `VocabADay/VocabADay/VocabADay` (the one with your `.swift` files and `words.json`) into the app. I checked the project file, and the `pronunciations` folder isn't part of it. So `Bundle.main.url(forResource: "word-1", …)` finds nothing.

Your Swift change (`say(_ word:)` with the player) is done correctly, so only the files need to move.

**Fix: move the files.** In **Finder**:
1. Make a folder `Pronunciations` inside **`FinalProject/VocabADay/VocabADay/VocabADay`**, next to `words.json` and `DayView.swift`.
2. Move all the **`word-…mp3`** files into it.
3. Move **`CREDITS.txt`** and **`credits.json`** out to the **`FinalProject`** folder, next to the script. They're for people reading the repo, not for the app. Anything in the app folder gets packed into the app.
4. Delete the now-empty `VocabADay/VocabADay/pronunciations` folder.

Your project uses synced folders, so Xcode picks up the new `Pronunciations` folder automatically. You should see it appear in the sidebar.

**Test**
1. **⌘B**, run, and tap 🔊 on today's word. You should hear a **real person**.
2. Try a word from the missing list, like **viridian**. It should be Apple's voice.
3. If every word still sounds robotic, the files didn't make it in. Check that `Pronunciations` shows up in Xcode's sidebar inside the app folder.

**Credit.** There's no README in `FinalProject` yet, and the one at the top of your repo is the class checklist. Make a short `FinalProject/README.md`, or add this to the top-level one:

> Pronunciation recordings from Wikimedia Commons (Wiktionary and Lingua Libre), Creative Commons licensed. Each file's author and license are listed in CREDITS.txt.

Then commit: "Human pronunciations for 86 words, with Apple's voice as a backup".

**The 4 missing words:** **sonder** (24), **murmuration** (26), **viridian** (69) and **saudade** (75).

**saudade** is the one I'd fix. It's Portuguese ("sow-DAH-duh"), and Apple's English voice will probably read it like an English word, which is wrong.

To fix these, record them yourself (or have a friend do it) with Voice Memos, export as mp3, and name them `word-24.mp3`, `word-26.mp3`, `word-69.mp3` and `word-75.mp3`. Then drop them in `Pronunciations`. They don't need credits, since they're yours. Otherwise Apple's voice covers them.

Once 🔊 works, the next step is **step 5: "More information" + example sentences**. Want me to write the 90 example sentences for you to check?

(Next message, after checking the repo again:)

Everything is in the right place now:
- **86 mp3s** are in `VocabADay/VocabADay/VocabADay/Pronunciations`, inside the app folder, so they get packed into the app.
- I checked the files, and all 86 are real audio, not error pages. They're 10–63 KB each, about **1.6 MB** in total, so the app stays small.
- `CREDITS.txt`, `credits.json` and the script are in `FinalProject`, outside the app, where they belong.
- `FinalProject/README.md` has the credit line.

Run the app and tap 🔊 on a few days to hear the real voices. A day with **viridian**, **sonder**, **murmuration** or **saudade** should still use Apple's voice.

**Small fix, unrelated to this step:** your repo has `.DS_Store` files committed (Finder's hidden settings files) even though `.gitignore` lists them. Your `.gitignore` has **two spaces** before `.DS_Store` and `**/xcuserdata/`, and Git reads those spaces as part of the name, so it never matches. Remove the leading spaces so each line starts at the beginning:

```
.DS_Store
**/xcuserdata/
```

Then, to remove the ones already committed, run this once in Terminal from the repo folder:
```
git rm -r --cached --ignore-unmatch '*.DS_Store'
```
and commit. The files stay on your Mac. Git just stops tracking them.

**Next is step 5: "More information" + example sentences.** The plan:
- Add an `"example"` sentence to each of the 90 words in `words.json`.
- Rename **"Where it comes from"** to **"More information"**, and show the origin story plus the example sentence inside it.

Because it's all in `WordHeader`, it shows up on both the Calendar and the day view.

Should I write the 90 example sentences and send you an updated `words.json` to check? Or would you rather write some of them yourself?

---

- (screenshot) The file "CREDITS.txt" couldn't be opened because there is no such file. Cannot find 'player' in scope.

**Answer:**

Two separate problems, both quick to fix.

**1. `Cannot find 'player' in scope` → the `player` line is in the wrong struct.**
The `player` property is at **line 30**, inside `struct DayView`. But the code that uses it (`player = recording` and `player?.play()`, around line 268) is inside **`struct WordHeader`**. Each struct only sees its own properties, so `WordHeader` can't find it.

**Fix:** cut this line from line 30 (inside `DayView`):

```swift
    @State private var player: AVAudioPlayer? // for the human recording. Kept here, or it stops right away
```

and paste it in `WordHeader`, right under the `synthesizer` line (around line 228):

```swift
struct WordHeader: View {
    let word: Word
    @State private var synthesizer = AVSpeechSynthesizer() // kept in @State, or it gets thrown away mid-word and goes silent
    @State private var player: AVAudioPlayer? // for the human recording. Kept here, or it stops right away
```

`VoiceRow` (around line 332) has its own `player` for "My recording". That one is correct and stays where it is.

**2. `CREDITS.txt couldn't be opened` → Xcode remembers a file that moved.**
At some point Xcode saw `CREDITS.txt` inside the project and planned to copy it into the app. You then moved it to `FinalProject` (correctly), but Xcode is still looking for it in the old place.

**Fix:**
1. **Product › Clean Build Folder** (⇧⌘K). This clears Xcode's memory of old files.
2. **⌘B** again.
3. If the error is still there, look in the left sidebar for `CREDITS.txt` shown in **red** (red means "file not found"). Right-click it › **Delete** › **Remove Reference**. That removes it from the project without deleting the real file in `FinalProject`.

After both fixes, **⌘B** should build, and 🔊 should play the real recordings.

---

### More information and example sentences

- Okay, it works, the next step. (example sentences for all 90 words, "More information")

**Answer:**

Step 5 is **"More information" + example sentences**. I wrote one example sentence for each of the 90 words and added them to your `words.json`. That file is ready for you to check.

**What I changed in `words.json`:** only a new `"example"` line in each word, right under `"meaning"`. I compared it with your current file, and nothing else changed. Every sentence actually uses its word, sometimes in a different form, like *scurried* or *preened*. I tried to make them everyday scenes you could photograph, like streets, parks, birds and colors, and a few are set in Shanghai.

Please **read through them** before you use the file, since they're your app's content. A few you might want to change:
- **40 thoroughfare** mentions Nanjing Road in Shanghai. Swap it for somewhere else if you like.
- **34 loaf** uses both meanings in one sentence ("we loafed… the cat loafed").
- **24 sonder** is an invented word, so any sentence with it sounds a little literary.

#### Step 0: Commit first

#### Step 1: Replace `words.json`
Replace the `words.json` in your app folder (`VocabADay/VocabADay/VocabADay`) with this one. In Finder, drag it in and choose **Replace**. Then change any sentences you want, directly in Xcode.

#### Step 2: `Model.swift`, add `example` to `Word`
Under `var meaning: String`, add:

```swift
    var example: String // one sentence that uses the word
```

It doesn't need `?`, because **every** word in the file has an example now. If one were missing, the app would crash on launch with a `keyNotFound` message in the console that tells you which word. That's the `fatalError` in `VocabDocument`'s `init` doing its job.

#### Step 3: `DayView.swift`, "More information" in `WordHeader`
Replace the whole `DisclosureGroup("Where it comes from") { … }` with:

```swift
            // DisclosureGroup = tap to open, close. Keeps the extra information hidden until you want it
            // https://developer.apple.com/documentation/swiftui/disclosuregroup
            DisclosureGroup("More information") {
                VStack(alignment: .leading, spacing: 8) {
                    // example sentence first: seeing the word used is the quickest way to get it
                    Text("Example").font(.caption).bold().foregroundStyle(.gray)
                    Text(word.example).italic()

                    // where the word comes from
                    Text("Origin").font(.caption).bold().foregroundStyle(.gray)
                    Text("\(word.origin.language), \(word.origin.country)").bold()
                    Text(word.origin.story)
                    if let note = word.origin.note { // only shows for the 2 words that have one
                        Text(note).font(.caption).foregroundStyle(.gray)
                    }
                }
                .frame(maxWidth: .infinity, alignment: .leading) // left-aligned, full width
            }
```

Two small labels, **Example** and **Origin**, split the inside into two parts so it doesn't read as one block of text. Because it's in `WordHeader`, it changes on **both** the Calendar and the day view at once.

#### Step 4: Test
1. **⌘B** and run. If the app crashes right away, read the console, because it's probably a typo you made while editing `words.json`, like a missing comma or quote.
2. On the calendar, tap **More information**. You should see the example in italics, then the origin.
3. Tap a past day and check that the example changes with the word.
4. Open **Edit**, and the day view should show the same thing.

#### Step 5: Commit
Something like "More information: example sentences for all 90 words".

That finishes steps 1–5. Next is **step 6, the 50 m rule** (no new photo within 50 m of an earlier one). Before we start, here are the questions from before, which decide how it works:
- 50 m from **every photo you've ever taken**, or only from **that day's** photos?
- What happens to a photo with **no location** (a screenshot, or location turned off): allowed or blocked?
- When a photo is too close, what should the person see? For example: "You already took a photo near here on Dec 3. Try somewhere new!"

---

### 10 m rule

- 10 m from every photo I've taken. If no location, it's allowed. When a photo is too close, show "Ah, visiting your favorite place again. You were here on Dec 3. Why not try somewhere new?" You'll be able to ignore it and upload anyway.

  Use CLLocation's distance(from:) for the meters, and an alert (Apple docs) for the popup.

**Answer:**

Got it:
- **10 m** from **every photo you've ever taken**.
- **No location → always allowed.**
- **Too close → a popup**, and you can still upload anyway.

The popup will look like this:

> **Ah, visiting your favorite place again.**
> You were here on Dec 3. Why not try somewhere new?
> **[Upload anyway]  [Try somewhere new]**

If the earlier visit was today, it says "You were here **earlier today**" instead of the date.

The check happens **before** the drawing editor opens. If you choose "Try somewhere new", the photo is thrown away, and you never draw on something you didn't keep.

#### Step 0: Commit first

#### Step 1: `Location.swift`, the 10 m check
Add this at the bottom of the file:

```swift
// MARK: - 10 m rule

// extension = adds a function to VocabDocument from this file (like extension VocabModel in Model.swift)
extension VocabDocument {
    // the most recent day I took a photo within 10 m of this location
    // nil = a new place, or the photo has no location (always allowed)
    func earlierVisit(near location: Location?) -> Date? {
        guard let location else { return nil } // no location: allowed
        let here = CLLocation(latitude: location.latitude, longitude: location.longitude)
        var lastVisit: Date? = nil
        for entry in model.items {
            for photo in entry.photos {
                guard let old = photo.location else { continue } // that photo has no location: skip it
                let there = CLLocation(latitude: old.latitude, longitude: old.longitude)
                if here.distance(from: there) <= 10 { // distance(from:) = meters between two points on Earth
                    lastVisit = max(lastVisit ?? entry.date, entry.date) // keep the most recent visit
                }
            }
        }
        return lastVisit
    }
}
```

**How 10 m compares with the coordinates you see:** 1° of latitude ≈ 111,000 m.
- Two photos **0.0001°** apart: 0.0001 × 111,000 = **11.1 m**, just outside the rule, so allowed.
- Two photos **0.00005°** apart: 0.00005 × 111,000 = **5.55 m**, inside, so you get the popup.

`distance(from:)` does this properly in every direction (north, east, diagonal), and it accounts for the Earth being round.

**What `max(lastVisit ?? entry.date, entry.date)` does:** the first time it finds a close photo, `lastVisit` is `nil`, so `??` uses `entry.date`, and `max(Dec 3, Dec 3)` = **Dec 3**. If it later finds one from Dec 7: `max(Dec 3, Dec 7)` = **Dec 7**. If it then finds an older one from Nov 20: `max(Dec 7, Nov 20)` = still **Dec 7**. So it always ends with the most recent visit.

**Keep in mind:** phone GPS is often only accurate to **5–20 m** in a city, because tall buildings bounce the signal. So 10 m will sometimes miss a repeat visit, or catch a spot that's really across the street. That's fine here, since the popup always lets you upload anyway.

#### Step 2: `DayView.swift`, check before the editor opens

**2a.** Add these with the other `@State` lines:

```swift
    @State private var tooClosePhoto: NewPhoto? // waiting for "Upload anyway" or "Try somewhere new"
    @State private var lastVisit: Date?         // when I was here before
    @State private var showTooClose = false     // shows the popup
```

**2b.** Add these inside `DayView`, under `cameraPhotoTaken`:

```swift
    // every new photo comes through here before the editor
    func offerPhoto(_ photo: NewPhoto) {
        if let visit = document.earlierVisit(near: photo.location) { // been within 10 m before
            lastVisit = visit
            tooClosePhoto = photo
            showTooClose = true // ask first
        } else {
            newPhoto = photo // new place (or no location): straight to the editor
        }
    }

    // "earlier today" or "on Dec 3"
    var visitText: String {
        guard let lastVisit else { return "before" }
        if Calendar.current.isDateInToday(lastVisit) { return "earlier today" }
        return "on " + lastVisit.formatted(.dateTime.month(.abbreviated).day())
    }
```

**2c.** Send both kinds of photos through `offerPhoto`:

- In `loadImage()`, change `newPhoto = NewPhoto(…)` to:
  ```swift
            offerPhoto(NewPhoto(image: image,
                                time: timeFromPhoto(data: data),         // original time stored in the photo
                                location: locationFromPhoto(data: data))) // gps stored in the photo
  ```

- In the camera's `onDismiss`, change `newPhoto = cameraPhoto` to:
  ```swift
            if let cameraPhoto { offerPhoto(cameraPhoto) } // check the camera photo too
  ```
  Keep the `cameraPhoto = nil` line after it.

**2d.** Add the popup. Put it next to the two `.fullScreenCover`s:

```swift
        // https://developer.apple.com/documentation/swiftui/view/alert(_:ispresented:actions:message:)
        .alert("Ah, visiting your favorite place again.", isPresented: $showTooClose) {
            Button("Upload anyway") {
                newPhoto = tooClosePhoto // opens the editor, like any other photo
                tooClosePhoto = nil
            }
            Button("Try somewhere new", role: .cancel) { // .cancel = the safe choice, shown bold
                tooClosePhoto = nil // photo thrown away
            }
        } message: {
            Text("You were here \(visitText). Why not try somewhere new?")
        }
```

**⌘B** to build.

#### Step 3: Test
The easiest test needs no walking: **pick the same library photo twice**. Same photo means the same GPS, so the distance is **0 m**.

1. **Add a picture** (one that has a location) › **Done**.
2. **Add a picture** again and pick the **same** photo. You should get the popup, saying "You were here **earlier today**".
3. **Try somewhere new**: nothing is added.
4. Do it again, but choose **Upload anyway**: the editor opens and the photo is added.
5. Pick a **screenshot** (no location). There's no popup.
6. On your phone: **Take a picture**, then take another one without moving. You should get the popup. Walk down the street and take another one, and there should be no popup.
7. **Delete** the old photo with the X, then add it again. There's no popup, because deleted photos don't count anymore.
8. Open a **past day** and add a photo from a place you used before. The popup should name that earlier date ("on Dec 3").

If the editor doesn't open after **Upload anyway**, tell me. Sometimes iOS needs a moment between closing a popup and opening a full screen, and that's a one-line fix.

#### Step 4: Commit
Something like "10 m rule: ask before uploading from a place I've already been".

Next is **step 7, the vocab test**. Before we design it:
- **Which words should it test?** Only days you've added a photo for, or every word up to today?
- **What kind of question?** Word → pick the meaning (multiple choice), your photo → which word was this, or both?
- **Is the step count unlock still part of it?**

---

### Vocab test

- Test only the days I've added a photo. Pick the picture associated with the word out of 3 other photos that I uploaded. No step count.

**Answer:**

Here's the design:

- The test only uses **days that have a photo**, up to **10 questions**, in random order.
- Each question shows the **word**, and you pick **your photo for it** out of **4 photos**: the right one, plus 3 from **other days**.
- After you tap, the **right photo gets a green border**, and if you picked wrong, **yours gets a red one**. Then you tap **Next**.
- At the end you see your **score**, with **Try again** for a new random test.
- The test opens from a **Test** button in the top-left corner of the calendar.

If a day has several photos, the test picks **one of them at random** each time, so it isn't always the same picture.

#### Step 0: Commit first

#### Step 1: New file `VocabTest.swift`
It's a whole new screen, so I'd give it its own file. That makes 9 files in total. If you'd rather keep 8, paste all of this at the bottom of `CalendarView.swift` instead.

**File › New › File from Template › SwiftUI View**, name it `VocabTest`, and replace everything in it with:

```swift
//
//  VocabTest.swift
//  VocabADay
//

import SwiftUI

// MARK: - TestQuestion

// one question: a word, and 4 photos to choose from
struct TestQuestion: Identifiable {
    let id = UUID()
    let word: String
    let answer: Photo     // the photo I took for this word
    let choices: [Photo]  // answer + photos from other days, shuffled
}

// MARK: - Making the test

extension VocabDocument {
    // up to 10 questions, only from days that have a photo
    func makeTest(maxQuestions: Int = 10) -> [TestQuestion] {
        let days = model.items.filter { entry in !entry.photos.isEmpty } // only days with a photo
        var questions: [TestQuestion] = []
        for day in days.shuffled().prefix(maxQuestions) { // random order, at most 10
            let answer = day.photos.randomElement()! // ! is safe: the filter kept only days with photos
            let others = days
                .filter { other in other.id != day.id }     // every OTHER day
                .shuffled()
                .prefix(3)                                  // 3 of them (fewer if I don't have that many)
                .map { other in other.photos.randomElement()! } // one photo from each
            let choices = ([answer] + others).shuffled()    // mix the right one in
            questions.append(TestQuestion(word: day.word, answer: answer, choices: choices))
        }
        return questions
    }
}

// MARK: - VocabTestView

struct VocabTestView: View {
    @Environment(VocabDocument.self) var document
    @Environment(\.dismiss) var dismiss

    @State private var questions: [TestQuestion] = []
    @State private var current = 0      // which question I'm on (0 = first)
    @State private var picked: Photo?   // the photo I tapped. nil = not answered yet
    @State private var score = 0

    let columns = [GridItem(.flexible()), GridItem(.flexible())] // 2 x 2 photos (same LazyVGrid as the calendar)

    var body: some View {
        VStack(spacing: 16) {
            if questions.count < 2 && current == 0 { // not enough days yet
                Text("Add photos on at least 2 days to take the test.")
                    .foregroundStyle(.gray)
            } else if current < questions.count { // a question
                let question = questions[current]

                Text("Question \(current + 1) of \(questions.count)") // current starts at 0, people count from 1
                    .font(.caption)
                    .foregroundStyle(.gray)
                Text(question.word)
                    .font(.largeTitle)
                    .bold()
                Text("Which photo did you take for this word?")

                LazyVGrid(columns: columns) {
                    ForEach(question.choices) { photo in
                        Button {
                            choose(photo, in: question)
                        } label: {
                            // same trick as the calendar squares: a fixed box, the photo fills it, extra is cut off
                            Color.gray.opacity(0.15)
                                .frame(height: 160)
                                .overlay {
                                    document.image(file: photo.file)?.resizable().scaledToFill()
                                }
                                .clipShape(RoundedRectangle(cornerRadius: 10))
                                .overlay {
                                    RoundedRectangle(cornerRadius: 10)
                                        .strokeBorder(borderColor(photo, question), lineWidth: 5)
                                }
                        }
                        .disabled(picked != nil) // one answer per question
                    }
                }

                if let picked { // answered: feedback + Next
                    Text(picked.id == question.answer.id ? "Correct!" : "Not quite. It's the green one.")
                        .font(.headline)
                    Button(current + 1 < questions.count ? "Next" : "See my score") {
                        self.picked = nil // self. = the @State, not the "picked" from the line above
                        current += 1
                    }
                    .buttonStyle(.borderedProminent)
                }
            } else { // finished
                Text("You got \(score) out of \(questions.count)")
                    .font(.largeTitle)
                    .bold()
                Button("Try again") { startTest() }
                    .buttonStyle(.borderedProminent)
                Button("Done") { dismiss() }
            }
            Spacer()
        }
        .padding()
        .navigationTitle("Vocab Test")
        .onAppear { startTest() }
    }

    func startTest() {
        questions = document.makeTest()
        current = 0
        score = 0
        picked = nil
    }

    func choose(_ photo: Photo, in question: TestQuestion) {
        picked = photo
        if photo.id == question.answer.id {
            score += 1
        }
    }

    // green = the right photo, red = my wrong pick, nothing before I answer
    func borderColor(_ photo: Photo, _ question: TestQuestion) -> Color {
        guard let picked else { return .clear } // not answered yet
        if photo.id == question.answer.id { return .green } // always show the right one
        if photo.id == picked.id { return .red }            // the one I picked, and it was wrong
        return .clear
    }
}

#Preview {
    NavigationStack {
        VocabTestView()
            .environment(VocabDocument())
    }
}
```

**How many choices each question gets:** `prefix(3)` takes *up to* 3 other days, so the number of choices is 1 + the number of other days, with at most 4.

| Days with photos | Other days for each question | Choices |
|---|---|---|
| 2 | 2 − 1 = 1 | 1 + 1 = **2** |
| 3 | 3 − 1 = 2 | 1 + 2 = **3** |
| 4 or more | 3 (capped by `prefix(3)`) | 1 + 3 = **4** |

With only 1 day, there would be nothing to choose between, so the test asks you to add photos on at least 2 days.

**How many questions:** `prefix(10)` on your shuffled days.
- 6 days with photos: `prefix(10)` takes all 6, so **6 questions**.
- 25 days: `prefix(10)` takes 10 of them, so **10 questions**, and a different 10 each time, since they're shuffled first.

**New things in this file:**
- **`shuffled()`** returns a new array in random order. **`randomElement()`** picks one random item, and returns `nil` if the array is empty, which is why the filter for days with photos makes the `!` safe.
- **`self.picked = nil`:** inside `if let picked { … }`, the name `picked` means the unwrapped photo from that line, which can't be changed. `self.picked` means the `@State` property itself.

#### Step 2: `CalendarView.swift`, add the Test button
In `.toolbar { … }`, next to the map button, add:

```swift
            ToolbarItem(placement: .topBarLeading) { // top left
                NavigationLink("Test") {
                    VocabTestView()
                }
            }
```

**⌘B** to build.

#### Step 3: Test the test
1. With photos on **4 or more days**: tap **Test**. You should see the word and 4 photos in a 2 × 2 grid.
2. Pick the **right** photo: it gets a green border, and the text says "Correct!".
3. On another question, pick a **wrong** one: yours turns red, and the right one turns green.
4. After the last question, **"See my score"** should show your score, like "You got 3 out of 4".
5. **Try again** gives a new order, and possibly different photos for days that have several.
6. With photos on only **1 day**, it should show the "at least 2 days" message. (A past day with photos you've since deleted doesn't count.)

#### Step 4: Commit
Something like "Vocab test: pick my photo for each word".

**Optional extras, if there's time:** a 🔊 next to the word in the test (it can reuse `say`), or saving your best score.

That leaves **step 8 (intro tips + dinosaur)** and **step 9 (Firebase)**. For the dinosaur, tell me where it should appear and what it should do, and whether it's from an earlier homework.

---

- Do you remember my Simon Says game that glows up? After clicking the wrong one, it glows red, and when you click the right one it glows green.

  Use the glow from my week 6 Simon Says (scaleEffect + shadow with withAnimation).

**Answer:**

Yes, your **Simon Says** (week 5/6). In `SimonCircle`, the glow was two modifiers, animated with `withAnimation(.easeInOut)`:

```swift
.scaleEffect(isLit ? 1.1 : 1.0)                    // grows a little when lit
.shadow(color: isLit ? color : .white, radius: 20) // colored glow around it
```

We can use the same idea in the test: the **right photo glows green** and **your wrong pick glows red**. Here are the changes in `VocabTest.swift`.

**1. Rename `borderColor` → `glowColor`.** Same function, new name, since it now colors the glow too. Right-click `borderColor` › **Refactor › Rename…** › `glowColor`.

**2. Add the glow to the photo button.** In the `label:` of the photo `Button`, under the `.overlay { RoundedRectangle … strokeBorder … }`, add the two Simon Says lines:

```swift
                                .overlay {
                                    RoundedRectangle(cornerRadius: 10)
                                        .strokeBorder(glowColor(photo, question), lineWidth: 5)
                                }
                                // glow like SimonCircle in my week 6 Simon Says
                                .scaleEffect(glowColor(photo, question) == .clear ? 1.0 : 1.05) // grows a little when it glows
                                .shadow(color: glowColor(photo, question), radius: 20)          // green or red glow around it
```

**Two differences from Simon Says:**
- **`.clear` instead of `.white`** when it's not glowing. Simon Says sat on a light blue background, where a white shadow is invisible. Here the background is the normal white or dark screen, so `.clear` is safer: no glow at all in dark mode either.
- **1.05 instead of 1.1**, because the photos sit next to each other in a grid, unlike Simon's circles. A photo box is about 170 points wide, and LazyVGrid leaves about 8 points between photos.
  - **At 1.1:** 170 × 1.1 = 187, so it grows 187 − 170 = 17 points, which is 17 ÷ 2 ≈ **8.5 points on each side**. That's more than the 8-point gap, so it would cover its neighbor.
  - **At 1.05:** 170 × 1.05 = 178.5, so it grows 8.5 points, which is 8.5 ÷ 2 ≈ **4 points on each side**. It still fits in the gap.

**3. Animate it, like your timer did.** In `choose(_:in:)`, wrap the change in `withAnimation`, the same `.easeInOut` as Simon Says:

```swift
    func choose(_ photo: Photo, in question: TestQuestion) {
        withAnimation(.easeInOut) { // glow fades in and the photo grows smoothly, like Simon Says lighting up
            picked = photo
        }
        if photo.id == question.answer.id {
            score += 1
        }
    }
```

Without `withAnimation`, the glow would just snap on. With it, SwiftUI smoothly animates both the scale (1.0 → 1.05) and the shadow color (clear → green or red), because both depend on `picked`.

**Test**
1. Tap the **right** photo. It should **grow slightly and glow green**.
2. On the next question, tap a **wrong** one. Yours should **glow red**, and the right one should **glow green** at the same time, so you can see which it was.
3. Check that the growing photos don't overlap their neighbors. If they do on a smaller phone, lower **1.05** to **1.03**.
4. Try **dark mode** too (Settings › Display & Brightness), since glows often look even better there.

Commit, for example: "Test: Simon Says glow for right and wrong answers".

---

- Can you make the text that shows up when it's wrong the meaning of the word?

**Answer:**

Yes. The test needs to know each word's meaning, so there are three small changes in `VocabTest.swift`.

**1. `TestQuestion`, add the meaning.** Under `let word: String`, add:

```swift
    let meaning: String   // shown when I pick the wrong photo
```

**2. `makeTest`, fill it in.** In the `questions.append(...)` line, add the meaning. `wordFor(date:)` looks up that day's full word from `words.json`, the same function the calendar uses:

```swift
            questions.append(TestQuestion(word: day.word,
                                          meaning: wordFor(date: day.date).meaning, // that day's word -> its meaning
                                          answer: answer,
                                          choices: choices))
```

The order matters here. Swift's automatic initializer takes the properties in the order they're written in the struct, so `meaning:` has to come right after `word:`.

**3. Show it when the answer is wrong.** Replace the feedback `Text(picked.id == question.answer.id ? … )` with:

```swift
                    if picked.id == question.answer.id {
                        Text("Correct!")
                            .font(.headline)
                    } else {
                        Text(question.meaning) // wrong: show what the word means, so I learn it
                            .multilineTextAlignment(.center) // long meanings wrap and stay centered
                    }
```

The green glow still shows which photo was right, and now the meaning appears under it, so a wrong answer becomes a quick reminder of the word.

**Test:** pick a wrong photo, and you should see the meaning instead of "Not quite". Pick the right one, and you should still see "Correct!".

---

### Dino and app icon

- Ready for the next step. (dinosaur animation) https://github.com/M-Manda/molab-2026-ima-manda_ It's somewhere in there.

  Use my week 2 Dino Game playground (DinoGame page), with a Timer like my Simon Says.

**Answer:**

Found it: your **week 2 Dino Game** (`week2/MyPlaygroundWeek02.playground/Pages/DinoGame`). It's an ASCII-art dinosaur that hops up and down every second, while cactuses and birds pass by in random order under a starry sky, printed line by line like a printer.

One thing to know: **that file isn't in your repo anymore.** A later commit (Sep 24) deleted the playground pages, and only Xcode's settings files are left in `week2`. I recovered the code from your Git history, so it isn't lost. And your README's link points to `week02`, which no longer exists.

**Making it work in the app.** The idea stays the same, but three things change:
- **Printing → a `Text` view.** Instead of `print()` in a loop with `Thread.sleep`, the frame becomes one `Text` with all 7 lines joined, in a **monospaced font** (every character the same width), so the art lines up exactly like in the console.
- **The 1-second loop → a timer**, the same `Timer.publish` + `.onReceive` you used in Simon Says. Each tick, the dino hops (dino1 ↔ dino2), everything shifts one step, and a random new cactus or bird comes in.
- **It has to fit on a phone.** Your console version is 6 shapes side by side, about 18 characters each, so 6 × 18 = **108 characters** wide. At a small monospaced font, a phone screen fits roughly 45–50 characters, so we'd show the **dino plus 2 obstacles**: 3 × 18 = **54 characters**, and let it shrink slightly to fit. The stars can stay as the sky above.

**Where should it appear?** Step 8 also includes the **intro**, so I'd combine them:

1. **Welcome screen on first launch** *(my suggestion)*: the dino runs across the top, with a short intro below. For example: "One new word every day. Go outside, find something that fits it, and take a photo. Your words build into a calendar and a map." Then a **Start** button. It shows only the very first time (we'd save that it was seen), plus an **ⓘ** button on the calendar to see it again. The running dino also fits the app's idea of walking around and exploring.
2. **Reward after the test:** the dino runs on the score screen, for example only when you get everything right.
3. **Both.**

For the intro itself, besides the welcome screen, Apple's **TipKit** could add little pop-up hints the first time, like "Tap Edit to add photos" next to the Edit button. That's optional, and a welcome screen alone is enough.

Which do you want: welcome screen, test reward, or both? And should I include the TipKit hints?

---

- I don't want a welcome screen or anything like that anymore. The dino should appear at the end of every page except the map and test.

**Answer:**

Got it, no welcome screen. The dino runs at the **bottom of the Calendar** and the **bottom of the day view**, and nowhere on the Map or the Test.

It's your week 2 Dino Game turned into a view:
- **Same art and same idea:** the dino hops every second, and cactuses and birds come in from the right and pass by in random order, under your starry sky.
- **`print()` in a loop → a timer**, the same `Timer.publish` + `.onReceive` as your Simon Says, updating one `Text`.
- **Narrower for a phone:** the dino + **2** obstacles instead of 5.

#### Step 0: Commit first

#### Step 1: `DayView.swift`, add `DinoView`
It's shared by both screens, so it goes with the other shared pieces (`WordHeader`, `PhotoSwiper`, `VoiceRow`). Paste this at the bottom of the file, above `#Preview`. The shapes are copied exactly from your playground, so don't change the spaces: they're what make the art line up.

```swift
// MARK: - Dino

// my week 2 Dino Game (DinoGame playground page), now a view instead of print()
// the dino hops every second, cactuses and birds come in from the right and pass by
// timer: same as my Simon Says (Timer.publish + .onReceive)
struct DinoView: View {
    @State private var frame = 0          // counts up every second (k in the playground)
    @State private var obstacles = [2, 6] // the 2 shapes next to the dino (indexes in allShapes)
    let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect() // ticks every 1 second

    let width = 56 // dino 18 + widest obstacle 19 + 19 = 56 characters

    let dino1 = [
        "           ____   ",
        "          | @  ]  ",
        "   ,    ,;| ,==   ",
        "   \\‘- ‘    |''   ",
        "    \\   ,^,/      ",
        "      ^^  ^^      ",
        "                  "
    ]

    let dino2 = [
        "                  ",
        "           ____   ",
        "          | @  ]  ",
        "   ,    ,;| ,==   ",
        "   \\‘- ‘    |''   ",
        "    \\   ,^,/      ",
        "      ^^  ^^      "
    ]

    let cactus1 = [
        "                  ",
        "                  ",
        "                  ",
        "          _       ",
        "      _ \\| |      ",
        "    \\| | | |      ",
        "     | | | |/     "
    ]

    let cactus2 = [
        "                  ",
        "                  ",
        "                  ",
        "     _  _         ",
        "    \\ \\| |        ",
        "      -| | _      ",
        "       | |//      "
    ]

    let cactus3 = [
        "                   ",
        "                   ",
        "                   ",
        "        _  _       ",
        "       | |/ /      ",
        "     \\ | | /       ",
        "      -| |         "
    ]

    let bird1 = [
        "                   ",
        "                   ",
        "          /        ",
        "        <<  -<     ",
        "          \\        ",
        "                   ",
        "                   "
    ]

    let bird2 = [
        "                   ",
        "          /        ",
        "        <<  -<     ",
        "          \\        ",
        "                   ",
        "                   ",
        "                   "
    ]

    let bird3 = [
        "          /        ",
        "        <<  -<     ",
        "          \\        ",
        "                   ",
        "                   ",
        "                   ",
        "                   "
    ]

    let stars = [
        "          +              ,                          .                                                          ,          ",
        "                                     .                             *              x             .      ^ -             *  ",
        "      ,                                     +                                                          \\  \\               ",
        "                       *                                ,                                     *         |  |     +        ",
        "               .                        .                                    ,        .                /  /               ",
        "                                                                                                      '-             .    "
    ]

    var allShapes: [[String]] { [dino1, dino2, cactus1, cactus2, cactus3, bird1, bird2, bird3] } // 0, 1 = dino. 2...7 = obstacles

    // one frame of the animation, as one block of text
    var picture: String {
        let dino = frame % 2 == 0 ? 0 : 1 // even frames dino1, odd frames dino2 = hopping (same as k % 2 in the playground)
        let order = [dino] + obstacles
        var rows: [String] = []
        for i in 0...6 { // 7 lines tall
            var row = ""
            for n in order {
                row += allShapes[n][i] // line i of every shape, side by side (the printer idea)
            }
            rows.append(row.padding(toLength: width, withPad: " ", startingAt: 0)) // every row exactly 56 wide
        }
        let sky = stars.map { line in String(line.prefix(width)) } // the stars, cut to fit the phone
        let ground = String(repeating: "_", count: width)
        return (sky + rows + [ground]).joined(separator: "\n") // \n = new line
    }

    var body: some View {
        Text(picture)
            .font(.system(size: 10, design: .monospaced)) // monospaced = every character the same width, so the art lines up
            .multilineTextAlignment(.leading) // NOT centered: centering would move each line differently and break the art
            .lineLimit(14)              // 6 star lines + 7 picture lines + 1 ground
            .minimumScaleFactor(0.5)    // on a small phone, shrink instead of wrapping lines
            .foregroundStyle(.gray)
            .accessibilityHidden(true)  // VoiceOver would read out every slash and space
            .padding(.top, 30)          // some space above it, at the end of the page
            .onReceive(timer) { _ in
                nextFrame()
            }
    }

    // every second: the dino hops, the obstacles move one step toward it
    // same as newOrder in the playground: drop the one next to the dino, add a random one at the end
    func nextFrame() {
        frame += 1
        obstacles = [obstacles[1], Int.random(in: 2...7)] // the first obstacle passes the dino, a new one comes in from the right
    }
}
```

**How it moves, frame by frame** (shape numbers: 2–4 = cactuses, 5–7 = birds):

| Frame | Dino | Obstacles | What happens |
|---|---|---|---|
| 0 | dino1 (up) | [2, 6] | cactus1, bird2 |
| 1 | dino2 (down) | [6, random, e.g. 4] | cactus1 passed the dino, bird2 moved next to it, cactus3 came in |
| 2 | dino1 (up) | [4, random] | and so on |

That's your playground's `newOrder` logic with fewer slots: it dropped `lastOrder[1]` (the one right next to the dino) and added a random one at the end.

**Why 56:** your shapes aren't all the same width. The dinos and cactus1–2 are **18** characters, while cactus3 and the birds are **19**. The widest frame is dino + two 19-wide shapes: 18 + 19 + 19 = **56**. A frame with narrower shapes, for example 18 + 18 + 18 = 54, gets padded with 56 − 54 = 2 spaces, so every frame is exactly the same width and the picture doesn't jump left and right.

**Will it fit?** A 10-point monospaced character is about 6 points wide, so 56 × 6 = **336 points**. An iPhone screen is about 393 points, minus 16 + 16 = 32 points of padding, which leaves 361. Since 336 < 361, it fits. On a smaller phone, `minimumScaleFactor(0.5)` shrinks the text instead of breaking lines.

**The `\\` in the art:** a single `\` inside a Swift string starts a special character, like `\n` for a new line. So `\\` means one real backslash, which is why the art in the code looks slightly different from what appears on screen. That's the same as in your playground.

#### Step 2: Put the dino at the end of both pages

**In `DayView`**, as the **last item** in the `VStack` inside the `ScrollView`, right after the note `TextField`:

```swift
                DinoView() // my week 2 Dino Game, at the end of the page
```

**In `CalendarView`**, as the **last item** in the `VStack` inside the `ScrollView`, after the note `Text`:

```swift
                DinoView() // my week 2 Dino Game, at the end of the page
```

Leave out `MapView.swift` and `VocabTest.swift`.

**⌘B** to build.

#### Step 3: Test
1. Scroll to the bottom of the **Calendar**. You should see the stars, the dino hopping every second, and cactuses and birds moving toward it.
2. Tap **Edit** and scroll down. The dino should be there too, above the button bar.
3. **Map** and **Test** should have no dino.
4. Check that the lines line up. If the art looks broken, a space in one of the shapes probably got lost while copying.
5. Try dark mode: the gray art should still be visible.

#### Step 4: Commit
Something like "Dino from week 2 at the end of the Calendar and day view".

Also, since the playground was deleted from your repo, you might want to put `DinoGame`'s code back in `week2`, so your README's week 2 link works again. The link says `week02`, so that needs fixing too. I can give you the recovered file if you want.

That leaves only **step 9: Firebase**.

---

- Why does it only have 2 obstacles in front of it?

**Answer:**

Only because of **screen width**. Your playground printed the dino + **5** obstacles to the console, which can be as wide as it likes. A phone isn't. Here's the math, using about 0.6 × the font size for the width of each monospaced character, and **361 points** of usable width on an iPhone (393 minus 32 of padding):

| Obstacles | Width in characters | Font size needed to fit |
|---|---|---|
| 2 | 18 + 2 × 19 = **56** | 361 ÷ 56 ≈ 6.4 pt per character → 6.4 ÷ 0.6 ≈ **10.7 pt** ✓ comfortable |
| 3 | 18 + 3 × 19 = **75** | 361 ÷ 75 ≈ 4.8 pt per character → 4.8 ÷ 0.6 = **8 pt**, small but readable |
| 5 (original) | 18 + 5 × 19 = **113** | 361 ÷ 113 ≈ 3.2 pt per character → 3.2 ÷ 0.6 ≈ **5.3 pt**, too tiny to see |

So 2 was the safe choice, but **3 still works** if you're fine with slightly smaller art. To switch to 3:

```swift
    @State private var obstacles = [2, 6, 4] // the 3 shapes in front of the dino

    let width = 75 // dino 18 + 3 obstacles × 19 = 75 characters
```

```swift
            .font(.system(size: 8, design: .monospaced)) // smaller, so 75 characters fit
```

And make `nextFrame` work for **any** number of obstacles:

```swift
    func nextFrame() {
        frame += 1
        // dropFirst() = everything except the first one (it passed the dino), then a new random one at the end
        obstacles = Array(obstacles.dropFirst()) + [Int.random(in: 2...7)]
    }
```

For example, `[2, 6, 4]` → `dropFirst()` gives `[6, 4]` → plus a random one gives `[6, 4, 7]`. This is exactly your playground's `newOrder`, which dropped `lastOrder[1]` and added a random one at the end.

With this version of `nextFrame`, changing the number of obstacles later only means changing the starting array, `width`, and the font size. Keep `minimumScaleFactor(0.5)`, so a smaller phone shrinks the art a bit more instead of breaking the lines.

---

- I don't want Firebase anymore. I want a thumbnail for the app.

**Answer:**

Sure, no Firebase. Before I write the steps, which kind of thumbnail do you mean?

1. **The app icon**: the picture on your home screen that you tap to open Vocab a Day. Right now it's the blank default icon. I'd help you design one (for example, something with a camera, a word, or your dino) and add it to `Assets.xcassets` in the sizes iOS needs.
2. **Small photo thumbnails inside the app**: your question from week 11. Right now the calendar squares, the big Map pins, and the test load the **full-size** photo just to show it tiny. Saving a small copy of each photo (like `2026-12-10-1-small.jpg`) would make those screens faster and use less memory as you add more photos.

Which one, or both?

---

- (app icon) It's saying it should be 1024x1024.

**Answer:**

Your icon was **1206 × 1206**, so I resized it to exactly **1024 × 1024**. That's `AppIcon.png`.

I also saved it as a **PNG with no transparency**. iOS requires app icons to be fully opaque, and a transparent area would make Xcode complain or show black. Your black background is perfect for that.

**To add it:**
1. In Xcode, open **`Assets.xcassets`** › **AppIcon**.
2. Drag `AppIcon.png` into the **Any Appearance** square, the 1024 × 1024 slot. One image is enough, because Xcode makes all the smaller sizes from it.
3. You can leave the **Dark** and **Tinted** squares empty. iOS then uses your icon in dark mode too, and since it's already black, it fits.
4. Run the app and go to the home screen. If the old blank icon is still there, delete the app from the phone and run it again, because iOS sometimes keeps the old icon cached.

**One thing to check on the phone:** iOS rounds the corners of every icon automatically. So the dashed ground line at the bottom gets cut a little at both ends, but the dino with "camera" sits safely in the middle. If you'd rather have the ground line fully visible, move the drawing up and in a bit, away from the edges.

Commit, for example: "App icon: dino with a camera".
