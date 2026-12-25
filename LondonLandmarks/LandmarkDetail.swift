import MapKit
import SwiftUI

struct LandmarkDetail: View {
    let landmark: Landmark

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Color.clear
                    .frame(height: 240)
                    .overlay { Image(landmark.image).resizable().scaledToFill() }
                    .clipped()
                    .accessibilityHidden(true)
                Group {
                    Text(landmark.address).foregroundStyle(.secondary)
                    Text(landmark.description)
                    Map(initialPosition: .region(region)) {
                        Marker(landmark.name, coordinate: landmark.coordinate)
                    }
                    .frame(height: 220)
                    .clipShape(.rect(cornerRadius: 16))
                    Button("Directions", systemImage: "figure.walk", action: openDirections)
                        .buttonStyle(.borderedProminent)
                        .controlSize(.large)
                }
                .padding(.horizontal)
            }
            .padding(.bottom)
        }
        .navigationTitle(landmark.name)
        .navigationBarTitleDisplayMode(.inline)
    }

    private var region: MKCoordinateRegion {
        MKCoordinateRegion(center: landmark.coordinate, latitudinalMeters: 700, longitudinalMeters: 700)
    }

    /// Opens Apple Maps with the way to the landmark.
    private func openDirections() {
        let item = MKMapItem(placemark: MKPlacemark(coordinate: landmark.coordinate))
        item.name = landmark.name
        item.openInMaps(launchOptions: [MKLaunchOptionsDirectionsModeKey: MKLaunchOptionsDirectionsModeWalking])
    }
}
