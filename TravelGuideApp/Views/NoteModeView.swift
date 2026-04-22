import SwiftUI

struct NoteModeView: View {
    @EnvironmentObject private var planner: PlannerViewModel

    var body: some View {
        NavigationStack {
            VStack(alignment: .leading, spacing: 12) {
                Text("Markdown 攻略")
                    .font(.headline)

                TextEditor(text: $planner.markdownNote)
                    .font(.system(.body, design: .monospaced))
                    .padding(8)
                    .overlay(
                        RoundedRectangle(cornerRadius: 8)
                            .stroke(Color.secondary.opacity(0.3), lineWidth: 1)
                    )

                List(planner.allPlaces) { place in
                    VStack(alignment: .leading, spacing: 4) {
                        Text(place.name).font(.headline)
                        Text("Day \(place.dayIndex) · \(place.timeLabel) · ⭐️\(String(format: \"%.1f\", place.rating))")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)

                        if let mapURL = place.mapURL {
                            Link("查看地图链接", destination: mapURL)
                                .font(.subheadline)
                        }
                    }
                }
                .listStyle(.plain)
                .frame(maxHeight: 250)
            }
            .padding()
            .navigationTitle("攻略编辑")
        }
    }
}
