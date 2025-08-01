import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            DashboardView()
                .tabItem {
                    Label("Dashboard", systemImage: "chart.bar")
                }

            ActionsView()
                .tabItem {
                    Label("Actions", systemImage: "checkmark.circle")
                }

            ProjectsView()
                .tabItem {
                    Label("Projects", systemImage: "folder")
                }

            AreasView()
                .tabItem {
                    Label("Areas", systemImage: "square.grid.2x2")
                }

            ResourcesView()
                .tabItem {
                    Label("Resources", systemImage: "book")
                }

            SettingsView()
                .tabItem {
                    Label("Settings", systemImage: "gearshape")
                }
        }
    }
}
