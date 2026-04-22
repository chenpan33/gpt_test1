import SwiftUI

@main
struct TravelGuideApp: App {
    @StateObject private var planner = PlannerViewModel.sample()

    var body: some Scene {
        WindowGroup {
            RootTabView()
                .environmentObject(planner)
        }
    }
}
