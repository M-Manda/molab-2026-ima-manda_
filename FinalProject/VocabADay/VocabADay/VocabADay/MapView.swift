//
//  EntryMap.swift
//  VocabADay
//
//  Created by uurdmandakh munkhbayar on 2026.12.03.
//

import SwiftUI
import MapKit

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

// small map with one pin, shown under a photo
// Map(coordinateRegion:annotationItems:) + MapMarker from molab-itp/09-Location ContentView.swift
struct DayMap: View {
    let photos: [Photo]

    var body: some View {
        let locations = photos.compactMap { photo in photo.location } // compactMap = map + throw away the nils
        if !locations.isEmpty { // if there are no photo has that has location, then show nothing
            Map(coordinateRegion: .constant(regionToFit(locations)), // .constant = fixed, the map stays on the pins
                annotationItems: locations) { location in
                MapMarker(coordinate: location.coordinate)
            }
            .frame(height: 200)
            .clipShape(Circle())
        }
    }
}

//  Created by uurdmandakh munkhbayar on 2026.11.29.
// MARK: - AllEntriresMapView

// every photo I've taken, placed where I took it
// Map(coordinateRegion:annotationItems:) from molab-itp/09-Location, MapAnnotation instead of MapMarker to show photos

// one pin on the big map: a photo + the word of its day
struct MapPin: Identifiable {
    let id: UUID
    let photo: Photo
    let word: String
}

struct AllEntriesMapView: View {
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
