//
//  PastDaysView.swift
//  VocabADay
//
//  Created by uurdmandakh munkhbayar on 2026.12.01.
//

import SwiftUI

// every day from november 1 to today, with that day's word. Tap one to add or change its photo
struct PastDaysView: View {
    @Environment(VocabDocument.self) var document

    // No future uploads
    var days: [Date] {
        let calendar = Calendar.current
        let start = calendar.startOfDay(for: document.startDate) // Nov 1, the same day the word list starts
        let today = calendar.startOfDay(for: Date())
        let count = calendar.dateComponents([.day], from: start, to: today).day! // days between them
        // 0...count includes both ends, so nov 1 and today are in the list
        let allDays = (0...count).map { n in calendar.date(byAdding: .day, value: n, to: start)! } // nov 1 + n days
        return allDays.reversed() // newest at the top. Remove .reversed() for nov 1 at the top
    }

    var body: some View {
        List {
            ForEach(days, id: \.self) { day in // Date is hashable, so it can be its own id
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
