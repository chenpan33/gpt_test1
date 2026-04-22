import SwiftUI
import MapKit

struct MapModeView: View {
    @EnvironmentObject private var planner: PlannerViewModel
    @State private var selectedPlace: Place?

    var body: some View {
        NavigationStack {
            VStack(spacing: 12) {
                Map(position: .constant(.automatic)) {
                    ForEach(planner.allPlaces) { place in
                        Annotation(place.name, coordinate: place.coordinate) {
                            Button {
                                selectedPlace = place
                            } label: {
                                Image(systemName: "mappin.circle.fill")
                                    .font(.title2)
                                    .foregroundStyle(.red)
                            }
                            .buttonStyle(.plain)
                        }
                    }
                }
                .frame(height: 380)
                .clipShape(RoundedRectangle(cornerRadius: 12))

                if let place = selectedPlace {
                    VStack(alignment: .leading, spacing: 6) {
                        Text(place.name).font(.headline)
                        Text("时间：\(place.timeLabel) · Day \(place.dayIndex)")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                        Text("简评：\(place.summary)")
                        Text("评分：\(String(format: \"%.1f\", place.rating))")
                            .font(.subheadline)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(12)
                    .background(.thinMaterial, in: RoundedRectangle(cornerRadius: 10))
                } else {
                    Text("点击地图图钉查看地点浓缩信息")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                        .frame(maxWidth: .infinity, alignment: .leading)
                }
            }
            .padding()
            .navigationTitle("地图总览")
        }
    }
}
