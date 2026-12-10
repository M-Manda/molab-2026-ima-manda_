//
//  Word.swift
//  VocabADay
//
//  Created by uurdmandakh munkhbayar on 2026.11.29.
//

import Foundation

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
