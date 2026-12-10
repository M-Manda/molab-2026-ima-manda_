//
//  EntryMap.swift
//  VocabADay
//
//  Created by uurdmandakh munkhbayar on 2026.12.03.
//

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
            annotationItems: [location]) { location in // one-item array, like locations() in the sample
            MapMarker(coordinate: location.coordinate)
        }
        .frame(height: 200)
        .clipShape(Circle())
    }
}

//  Created by uurdmandakh munkhbayar on 2026.11.29.
// MARK: - AllEntriresMapView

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
        .onAppear { region = regionForAllEntries() } // zoom so all photos fit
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
