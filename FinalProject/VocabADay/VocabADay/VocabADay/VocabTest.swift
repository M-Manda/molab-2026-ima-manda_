//
//  VocabTest.swift
//  VocabADay
//
//  Created by uurdmandakh munkhbayar on 2026.12.10.
//

import SwiftUI

// MARK: - TestQuestion

// one question: a word, and 4 photos to choose from
struct TestQuestion: Identifiable {
    let id = UUID()
    let word: String
    let meaning: String // shown when I pick the wrong photo
    let answer: Photo // the photo I took for this word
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
                .filter { other in other.id != day.id } // every OTHER day
                .shuffled()
                .prefix(3) // 3 of them (fewer if I don't have that many)
                .map { other in other.photos.randomElement()! } // one photo from each
            let choices = ([answer] + others).shuffled() // mix the right one in
            questions.append(TestQuestion(word: day.word,
                                          meaning: wordFor(date: day.date).meaning, // that day's word -> its meaning
                                          answer: answer,
                                          choices: choices))
        }
        return questions
    }
}

// MARK: - VocabTestView

struct VocabTestView: View {
    @Environment(VocabDocument.self) var document
    @Environment(\.dismiss) var dismiss

    @State private var questions: [TestQuestion] = []
    @State private var current = 0 // which question I'm on (0 = first)
    @State private var picked: Photo? // the photo I tapped. nil = not answered yet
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
                    .foregroundStyle(.gray)
                Text(question.word)
                    .font(.largeTitle)
                    .bold()
                Text("Which photo did you take for this word? Try to remember..")

                LazyVGrid(columns: columns) {
                    ForEach(question.choices) { photo in
                        Button {
                            choose(photo, in: question)
                        } label: {
                            // same trick as the calendar squares. a fixed box, the photo fills it, extra is cut off
                            Color.gray.opacity(0.15)
                                .frame(height: 160)
                                .overlay {
                                    document.image(file: photo.file)?.resizable().scaledToFill()
                                }
                                .clipShape(RoundedRectangle(cornerRadius: 10))
                                .overlay {
                                    RoundedRectangle(cornerRadius: 10)
                                        .strokeBorder(glowColor(photo, question), lineWidth: 1)
                                }
                            // glow like SimonCircle in my week 6 Simon Says
                                .scaleEffect(glowColor(photo, question) == .clear ? 1.0 : 1.05) // grows a little when it glows
                                .shadow(color: glowColor(photo, question), radius: 20)          // green or red glow around it
                        }
                        .disabled(picked != nil) // one answer per question
                    }
                }

                if let picked { // answered: feedback + Next
                    Text(picked.id == question.answer.id ? "Well done ;)" : question.meaning)
                    Button(current + 1 < questions.count ? "Next" : "See my score") {
                        self.picked = nil // self. = the @State, not the "picked" from the line above
                        current += 1
                    }
//                    .buttonStyle(.borderedProminent)
                }
            } else { // finished
                Text("You got \(score) out of \(questions.count)")
                    .font(.largeTitle)
                    .bold()
                Button("Try again") { startTest() }
//                    .buttonStyle(.borderedProminent)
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
        withAnimation(.easeInOut) { // glow fades in and the photo grows smoothly, like Simon Says lighting up
            picked = photo
        }
        if photo.id == question.answer.id {
            score += 1
        }
    }

    // green = the right photo, red = my wrong pick, nothing before I answer
    func glowColor(_ photo: Photo, _ question: TestQuestion) -> Color {
        guard let picked else { return .clear } // not answered yet
        if photo.id == question.answer.id { return .green } // always show the right one
        if photo.id == picked.id { return .red } // the one I picked, and it was wrong
        return .clear
    }
}

#Preview {
    NavigationStack {
        VocabTestView()
            .environment(VocabDocument())
    }
}
