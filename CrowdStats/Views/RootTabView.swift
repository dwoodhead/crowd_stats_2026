import SwiftUI

/// The app's four main tabs. Each is a placeholder until the clickable skeleton step.
struct RootTabView: View {
    var body: some View {
        TabView {
            PlaceholderScreen(title: "Home", message: "Live and recent games from teams you follow.")
                .tabItem { Label("Home", systemImage: "house") }

            PlaceholderScreen(title: "Search", message: "Find teams by name, club, or location.")
                .tabItem { Label("Search", systemImage: "magnifyingglass") }

            PlaceholderScreen(title: "My Teams", message: "Teams you run or follow.")
                .tabItem { Label("My Teams", systemImage: "person.3") }

            PlaceholderScreen(title: "Profile", message: "Your info and the games you've tracked.")
                .tabItem { Label("Profile", systemImage: "person.crop.circle") }
        }
    }
}

struct PlaceholderScreen: View {
    let title: String
    let message: String

    var body: some View {
        NavigationStack {
            ContentUnavailableView(title, systemImage: "figure.water.fitness", description: Text(message))
                .navigationTitle(title)
        }
    }
}

#Preview {
    RootTabView()
}
