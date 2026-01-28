import SwiftUI

@main
struct StopScrollApp: App {
    @StateObject private var dataStore = DataStore()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(dataStore)
        }
    }
}

struct ContentView: View {
    @State private var showSettings = false

    var body: some View {
        ZStack(alignment: .topTrailing) {
            FeedView()

            Button {
                showSettings = true
            } label: {
                Image(systemName: "gearshape")
                    .font(.system(size: 20, weight: .light))
                    .foregroundStyle(.secondary)
                    .padding(16)
            }
        }
        .sheet(isPresented: $showSettings) {
            SettingsView()
        }
    }
}
