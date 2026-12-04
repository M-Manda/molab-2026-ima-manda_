//
//  AllEntriesMapView.swift
//  VocabADay
//
//  Created by uurdmandakh munkhbayar on 2026.11.29.
//

import SwiftUI
import MapKit

// every photo I've taken, placed where I took it
// Map(coordinateRegion:annotationItems:) from molab-itp/09-Location, MapAnnotation instead of MapMarker to show photos
struct AllEntriesMapView: View {
    @Environment(VocabDocument.self) var document
    @State private var region = MKCoordinateRegion() // @State because you drag, zoom this map

    var entriesWithLocation: [DayEntry] {
        document.model.items.filter { $0.location != nil } // skip entries without a location
    }

    var body: some View {
        Map(coordinateRegion: $region, annotationItems: entriesWithLocation) { entry in
            MapAnnotation(coordinate: entry.location!.coordinate) { // ! is safe, the filter removed every nil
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
        .onAppear {
            // debug: what does the map actually get?
            print("all entries:", document.model.items.count, "with location:", entriesWithLocation.count)
            for entry in document.model.items {
                print(entry.date, entry.word, entry.location as Any)
            }
        }
//        .onAppear { region = regionForAllEntries() } // zoom so all photos fit
    }

    // a region that contains every entry
    func regionForAllEntries() -> MKCoordinateRegion {
        let locations = entriesWithLocation.map { $0.location! }
        if locations.isEmpty { // no photos with a location yet, show the whole world
            return MKCoordinateRegion(center: CLLocationCoordinate2D(latitude: 0, longitude: 0), span: MKCoordinateSpan(latitudeDelta: 180, longitudeDelta: 360))
        }
        let latitudes = locations.map { $0.latitude }
        let longitudes = locations.map { $0.longitude }
        let minLat = latitudes.min()!, maxLat = latitudes.max()! // ! is safe, not empty (checked above)
        let minLon = longitudes.min()!, maxLon = longitudes.max()!

        let center = CLLocationCoordinate2D(latitude: (minLat + maxLat) / 2, // halfway between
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
