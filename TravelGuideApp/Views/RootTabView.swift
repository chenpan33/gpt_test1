import SwiftUI

struct RootTabView: View {
    var body: some View {
        TabView {
            NoteModeView()
                .tabItem {
                    Label("笔记", systemImage: "note.text")
                }

            MapModeView()
                .tabItem {
                    Label("地图", systemImage: "map")
                }
        }
    }
}
