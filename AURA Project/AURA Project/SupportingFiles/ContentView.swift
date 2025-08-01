import SwiftUI

enum MainTab: Int, CaseIterable {
    case dashboard, actions, projects, areas, resources
}

struct ContentView: View {
    @State private var showSettings = false
    @State private var showNewAction = false
    @State private var selectedTab: MainTab = .dashboard

    var pageTitle: String {
        switch selectedTab {
        case .dashboard: return "Today"
        case .actions: return "Actions"
        case .projects: return "Projects"
        case .areas: return "Areas"
        case .resources: return "Resources"
        }
    }

    // Helper to estimate tab bar height (standard is ~49, extra for safe area)
    var tabBarOffset: CGFloat {
        let keyWindow = UIApplication.shared.connectedScenes
            .compactMap { ($0 as? UIWindowScene)?.keyWindow }
            .first
        let bottomInset = keyWindow?.safeAreaInsets.bottom ?? 0
        return 49 + bottomInset + 16 // 16pt for slightly more spacing above tab bar
    }

    var body: some View {
        ZStack {
            NavigationView {
                TabView(selection: $selectedTab) {
                    DashboardView()
                        .tag(MainTab.dashboard)
                        .tabItem {
                            Image(systemName: "chart.bar")
                            Text("Today")
                        }
                    ActionsView()
                        .tag(MainTab.actions)
                        .tabItem {
                            Image(systemName: "checkmark.circle")
                            Text("Actions")
                        }
                    ProjectsView()
                        .tag(MainTab.projects)
                        .tabItem {
                            Image(systemName: "folder")
                            Text("Projects")
                        }
                    AreasView()
                        .tag(MainTab.areas)
                        .tabItem {
                            Image(systemName: "square.grid.2x2")
                            Text("Areas")
                        }
                    ResourcesView()
                        .tag(MainTab.resources)
                        .tabItem {
                            Image(systemName: "book")
                            Text("Resources")
                        }
                }
                .navigationBarTitleDisplayMode(.inline)
            }
            // Custom header with blue, subtle title and gear
            VStack {
                HStack(alignment: .bottom) {
                    Text(pageTitle)
                        .font(.title2)
                        .fontWeight(.semibold)
                        .foregroundColor(Color.blue.opacity(0.7))
                        .shadow(color: Color.blue.opacity(0.10), radius: 2, x: 0, y: 1)
                    Spacer()
                    Button(action: { showSettings = true }) {
                        Image(systemName: "gearshape")
                            .font(.title2)
                            .foregroundColor(.primary)
                            .padding(.trailing, 8)
                    }
                    .sheet(isPresented: $showSettings) {
                        SettingsView()
                    }
                }
                .padding(.top) // <-- This will respect the safe area automatically!
                .padding(.horizontal, 16)
                Spacer()
            }
            .zIndex(2)
            // Smaller, simple FAB at Bottom Right, above TabView, offset up to not overlap
            VStack {
                Spacer()
                HStack {
                    Spacer()
                    Button(action: {
                        showNewAction = true
                    }) {
                        Circle()
                            .fill(Color.blue)
                            .frame(width: 48, height: 48)
                            .shadow(color: Color.blue.opacity(0.28), radius: 8, x: 0, y: 6)
                            .overlay(
                                Image(systemName: "plus")
                                    .font(.system(size: 22, weight: .bold))
                                    .foregroundColor(.white)
                                    .shadow(color: Color.white.opacity(0.7), radius: 1, x: 0, y: 1)
                            )
                    }
                    .padding(.trailing, 22)
                    .padding(.bottom, tabBarOffset) // Above tab bar, with extra spacing
                    .sheet(isPresented: $showNewAction) {
                        NewActionView()
                    }
                }
            }
        }
        // REMOVE .ignoresSafeArea(.all, edges: .top)
    }
}
