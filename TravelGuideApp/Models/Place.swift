import Foundation
import MapKit

struct Place: Identifiable, Hashable {
    let id: UUID
    var name: String
    var coordinate: CLLocationCoordinate2D
    var mapURL: URL?
    var dayIndex: Int
    var timeLabel: String
    var summary: String
    var rating: Double

    init(
        id: UUID = UUID(),
        name: String,
        latitude: Double,
        longitude: Double,
        mapURL: URL? = nil,
        dayIndex: Int,
        timeLabel: String,
        summary: String,
        rating: Double
    ) {
        self.id = id
        self.name = name
        self.coordinate = CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
        self.mapURL = mapURL
        self.dayIndex = dayIndex
        self.timeLabel = timeLabel
        self.summary = summary
        self.rating = rating
    }
}

struct ItineraryDay: Identifiable {
    let id = UUID()
    var dayNumber: Int
    var title: String
    var places: [Place]
}
