import SwiftUI

struct LandmarkList: View {
    // The file is part of the app, so a failure here is a mistake in the project.
    private let landmarks = try! Landmark.loadAll()

    var body: some View {
        NavigationStack {
            List(landmarks) { landmark in
                NavigationLink(value: landmark) {
                    HStack(spacing: 16) {
                        Image(landmark.image)
                            .resizable()
                            .scaledToFill()
                            .frame(width: 96, height: 72)
                            .clipShape(.rect(cornerRadius: 12))
                            .accessibilityHidden(true)
                        VStack(alignment: .leading, spacing: 4) {
                            Text(landmark.name).font(.headline)
                            Text(landmark.address).font(.subheadline).foregroundStyle(.secondary)
                        }
                    }
                }
            }
            .listStyle(.plain)
            .navigationTitle("London Landmarks")
            .navigationDestination(for: Landmark.self, destination: LandmarkDetail.init)
        }
    }
}

#Preview {
    LandmarkList()
}
