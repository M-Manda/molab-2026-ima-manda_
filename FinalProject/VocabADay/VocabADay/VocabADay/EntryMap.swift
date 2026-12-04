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
