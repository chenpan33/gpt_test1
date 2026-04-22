import Foundation
import MapKit
import Combine

final class PlannerViewModel: ObservableObject {
    @Published var markdownNote: String
    @Published var days: [ItineraryDay]

    init(markdownNote: String, days: [ItineraryDay]) {
        self.markdownNote = markdownNote
        self.days = days
    }

    var allPlaces: [Place] {
        days.flatMap(\.places)
    }

    func places(for day: Int) -> [Place] {
        days.first(where: { $0.dayNumber == day })?.places ?? []
    }

    static func sample() -> PlannerViewModel {
        let day1Places = [
            Place(
                name: "浅草寺",
                latitude: 35.7148,
                longitude: 139.7967,
                mapURL: URL(string: "https://maps.apple.com/?q=Senso-ji"),
                dayIndex: 1,
                timeLabel: "09:00",
                summary: "早晨人少，适合拍照",
                rating: 4.6
            ),
            Place(
                name: "东京晴空塔",
                latitude: 35.7101,
                longitude: 139.8107,
                mapURL: URL(string: "https://maps.apple.com/?q=Tokyo+Skytree"),
                dayIndex: 1,
                timeLabel: "12:30",
                summary: "俯瞰城市，建议提前预约",
                rating: 4.7
            )
        ]

        let day2Places = [
            Place(
                name: "明治神宫",
                latitude: 35.6764,
                longitude: 139.6993,
                mapURL: URL(string: "https://maps.apple.com/?q=Meiji+Jingu"),
                dayIndex: 2,
                timeLabel: "10:00",
                summary: "适合慢逛，林荫环境好",
                rating: 4.8
            )
        ]

        let markdown = """
        # 东京 3 日攻略

        ## Day 1
        - [x] 浅草寺（文化+美食）
        - [ ] 东京晴空塔（夜景）

        ## Day 2
        - [ ] 明治神宫（散步）

        ## 交通提示
        - 优先地铁 + 步行
        - 高峰期尽量错峰
        """

        return PlannerViewModel(
            markdownNote: markdown,
            days: [
                ItineraryDay(dayNumber: 1, title: "古都与城市天际线", places: day1Places),
                ItineraryDay(dayNumber: 2, title: "公园与街区漫游", places: day2Places)
            ]
        )
    }
}
