//
//  CalendarView.swift
//  VocabADay
//
//  Created by uurdmandakh munkhbayar on 2026.11.11.
//

// calendar source: https://www.hackingwithswift.com/quick-start/swiftui/how-to-create-a-date-picker-and-read-values-from-it
// picture gried learned from: https://www.hackingwithswift.com/quick-start/swiftui/how-to-position-views-in-a-grid-using-lazyvgrid-and-lazyhgrid
// DatePicker, .graphical style: https://developer.apple.com/documentation/swiftui/datepicker

import SwiftUI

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
                                .overlay { if isSelected { Color.green.opacity(0.35) } } // selected = green tint over the photo
                                .overlay { Text("\(n + 1)").bold().foregroundStyle(.white).shadow(radius: 3) } // day number on top
                                .clipped() // cut off the part of the photo outside the square
                                .overlay { // today = outline. After .clipped so the line isn't cut off
                                    if isToday {
                                        RoundedRectangle(cornerRadius: 4).strokeBorder(.green, lineWidth: 3)
                                    }
                                }
                                .opacity(canPick ? 1 : 0.5) // greyed out if you can't pick it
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
                VoiceRow(date: selectedDate) // > play only. Hidden if that day has no recording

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
                DinoView() // my week 2 Dino Game, at the end of the page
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
            ToolbarItem(placement: .topBarLeading) { // top left
                NavigationLink("Test") {
                    VocabTestView()
                }
            }
        }
    }

    // can this day be tapped? Only from Nov 1 (first word) to today
    func canSelect(_ day: Date) -> Bool {
        let first = calendar.startOfDay(for: document.startDate) // Nov 1, 00:00
        let today = calendar.startOfDay(for: Date()) // today, 00:00
        let thisDay = calendar.startOfDay(for: day)
        return thisDay >= first && thisDay <= today
    }

    // < and > : same day number in the next/previous month, but never outside Nov 1 ... today
    func moveMonth(by value: Int) {
        let moved = calendar.date(byAdding: .month, value: value, to: selectedDate)!
        selectedDate = min(max(moved, document.startDate), Date()) // max = not before Nov 1, min = not after today
    }
}

#Preview {
    NavigationStack {
        CalendarView()
            .environment(VocabDocument())
    }
}
