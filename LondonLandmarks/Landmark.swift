import CoreLocation

struct Landmark: Decodable, Hashable, Identifiable {
    let name: String
    let address: String
    let description: String
    /// The name of the photo in the asset catalog.
    let image: String
    let latitude: Double
    let longitude: Double

    var id: String { name }

    var coordinate: CLLocationCoordinate2D {
        CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
    }

    private enum CodingKeys: String, CodingKey {
        case name = "Name"
        case address = "Address"
        case description = "Description"
        case image = "Image"
        case latitude = "Latitude"
        case longitude = "Longitude"
    }

    /// Reads the landmarks from Landmarks.plist.
    static func loadAll(from bundle: Bundle = .main) throws -> [Landmark] {
        guard let url = bundle.url(forResource: "Landmarks", withExtension: "plist") else {
            throw CocoaError(.fileNoSuchFile)
        }
        return try PropertyListDecoder().decode([Landmark].self, from: Data(contentsOf: url))
    }
}
