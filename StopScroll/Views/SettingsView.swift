import SwiftUI

struct SettingsView: View {
    @EnvironmentObject private var dataStore: DataStore
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            List {
                Section {
                    Toggle("Enable Scroll Replacement Mode", isOn: $dataStore.scrollReplacementEnabled)
                        .tint(.primary)
                } footer: {
                    Text("When enabled, the app will prompt you when you open social media apps.")
                        .font(.system(size: 13))
                        .foregroundStyle(.tertiary)
                }

                Section {
                    HStack {
                        Text("Cards viewed today")
                        Spacer()
                        Text("\(dataStore.dailyScrollCount.count)")
                            .font(.system(size: 15, weight: .medium, design: .monospaced))
                            .foregroundStyle(.secondary)
                    }

                    HStack {
                        Text("Actions completed today")
                        Spacer()
                        Text("\(dataStore.todayActionsCount)")
                            .font(.system(size: 15, weight: .medium, design: .monospaced))
                            .foregroundStyle(.secondary)
                    }

                    HStack {
                        Text("Reflections saved today")
                        Spacer()
                        Text("\(dataStore.todayReflectionsCount)")
                            .font(.system(size: 15, weight: .medium, design: .monospaced))
                            .foregroundStyle(.secondary)
                    }
                } header: {
                    Text("Today")
                }

                Section {
                    HStack {
                        Text("Total actions completed")
                        Spacer()
                        Text("\(dataStore.completedActions.count)")
                            .font(.system(size: 15, weight: .medium, design: .monospaced))
                            .foregroundStyle(.secondary)
                    }

                    HStack {
                        Text("Total reflections saved")
                        Spacer()
                        Text("\(dataStore.savedReflections.count)")
                            .font(.system(size: 15, weight: .medium, design: .monospaced))
                            .foregroundStyle(.secondary)
                    }
                } header: {
                    Text("All Time")
                }
            }
            .listStyle(.insetGrouped)
            .navigationTitle("Settings")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Done") {
                        dismiss()
                    }
                    .fontWeight(.medium)
                }
            }
        }
    }
}

#Preview {
    SettingsView()
        .environmentObject(DataStore())
}
