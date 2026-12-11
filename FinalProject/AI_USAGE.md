# How I used AI in Vocab a Day

Following the course AI statement: AI is cited like any other source, with a note on how it was used, and my work is kept separate from the AI's work. The full conversation is in [ClaudQandA.md](ClaudQandA.md).

---

## 1. Tools I used

From the week 10 "AI Coding Landscape" list:

| Tool | Used? | How |
|---|---|---|
| **Claude** (Anthropic), claude.ai, lan:  pro | **Yes** | Main AI. Chat in a claude.ai Project, with Claude reading my GitHub repo.  |
| Xcode AI chat / Intelligence in Xcode | No |  |
| GitHub Copilot | No |  |
| Cursor | No |  |
| Bitrig | No |  |

**Citation** (Harvard guide format):
Anthropic. (2026). *Claude* (Opus 5.5) [Large language model]. https://claude.ai. Conversations from November–December 2026, log in ClaudQandA.md.

---

## 2. How I worked with it

I used Claude as a step-by-step tutor, not as a code generator. For every feature, I asked for small numbered steps, typed the code into Xcode myself, and required a comment on every line, so I could understand each part. I told it which source to build on each time: the class samples 09-Location and 10-SpeakUp, my own Simon Says (week 6) and Dino Game (week 2), Apple's documentation, and WWDC25 sessions. When something broke, I sent it the Xcode error or my repo link, and it explained the cause before giving the fix. I also asked it to explain the code my professor might ask about, so I could explain it in my own words. Before building the bigger features, I made the design decisions myself (how the screens look, what's editable where, the rules for the 10 m check and the test) and only then asked for code.

---

## 3. What the AI made vs. what I made

**Written by AI (Claude):**
- The **word list** in `words.json`: the 90 words, their **meanings** (paraphrased in its own words, not copied from Oxford or another dictionary), the **origin stories**, the photo hints, and the **90 example sentences**
- `download_pronunciations.py`, the script that downloaded the recordings
- Code suggestions in the step-by-step instructions, which I typed in, tested and changed

**Made by me:**
- The **app idea** and the **design decisions**: calendar as home, read-only calendar with an Edit button, multiple photos per day, the note, the 10 m rule and its message, the test format, the dino placement
- The **dino ASCII art** and animation logic (week 2 Dino Game)
- The **glow effect** (week 6 Simon Says)
- The **app icon** drawing (the AI only resized it to 1024 × 1024)

**Third-party:**
- **Pronunciation recordings:** 86 recordings from Wikimedia Commons (Wiktionary and Lingua Libre), Creative Commons, credited in `CREDITS.txt`
- **Class samples:** 06-ImageEditDemoJSON, 09-Location, 10-SpeakUp (based on Paul Hudson's code)

---

## 4. Where the AI was wrong, or where I overruled it

- **Location code:** its first version used its own `LocationFinder` class and the newer Map API. I replaced it with the class sample 09-Location.
- **Pronunciation downloads:** its first script used a dictionary site whose audio links were broken (404 errors). The second version hit Wikimedia's rate limit (429 errors). It took three versions of the script to work (86 of 90 words).
- **Wrong folder:** the mp3s ended up one folder above the app folder, so they weren't in the app. The AI caught it by checking my repo.
- **Bugs it introduced or missed:** a missing `import Combine`, and the `player` property placed in the wrong struct.
- **I pushed back on its suggestions:**
  - It suggested a **welcome screen** for the dino and intro. I said no, and put the dino at the end of each page instead.
  - **The distance rule:** the AI's version blocked a photo that was too close. I changed my own 50 m idea to **10 m**, made it a popup you can ignore ("Upload anyway"), and chose to always allow photos without GPS.
  - It suggested Apple's text-to-speech for pronunciation. I tried a Premium voice, still found it robotic, and chose **real human recordings** instead.
- **Firebase:** I dropped multi-user sharing from my own plan, to finish the other features well.
- **Presentation:** it started building a slide deck. I stopped it and asked only for screenshot ideas and bullet points, and made the slides myself.

---

## 5. Credits and licenses

- **Pronunciation recordings:** Wikimedia Commons (Wiktionary, Lingua Libre), Creative Commons. Each file's author and license: [CREDITS.txt](CREDITS.txt)
- **Class samples (molab-itp):** 06-ImageEditDemoJSON, 09-Location, 10-SpeakUp (based on Paul Hudson's code)
- **Apple:** WWDC25 *Meet PaperKit*, WWDC25 *Go further with MapKit*, the SwiftUI Landmarks tutorial, and the SwiftUI, AVFoundation and ImageIO documentation (full list in [README.md](README.md#sources))
- **Hacking with Swift:** LazyVGrid, DatePicker
- **AI:** Claude (Anthropic), see section 1

---

## 6. Cost

**What's my monthly AI spend?**

I used Claude Pro at 20$ a moth

*Would a free tier have been enough?* Probably not for this project, because my conversations were long and included reading my repo and writing files, which hits the free limits quickly. A free tier would work for shorter questions.

---

## 7. Reflection

- **What I learned: **How Codable and file saving work together, how EXIF metadata stores GPS and time, how to debug from Xcode error messages.
- **What I couldn't have built without AI in this time:** the pronunciation download script, the 90 example sentences, and reading GPS and time from EXIF.
- **What I'd still do myself next time:** Designing the data model first, writing more of the code before asking, and checking the AI's words against a dictionary.
- **A tip for next year's students:** Ask for small steps with a comment on every line, and tell the AI which class sample to use. Otherwise it writes its own version and you wouln't understand.
