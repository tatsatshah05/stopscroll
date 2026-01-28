import Foundation
import SwiftUI

@MainActor
class DataStore: ObservableObject {
    @Published var completedActions: [CompletedAction] = []
    @Published var savedReflections: [SavedReflection] = []
    @Published var dailyScrollCount: DailyScrollCount

    @AppStorage("scrollReplacementEnabled") var scrollReplacementEnabled: Bool = false

    private let actionsKey = "completedActions"
    private let reflectionsKey = "savedReflections"
    private let scrollCountKey = "dailyScrollCount"

    init() {
        self.dailyScrollCount = DailyScrollCount()
        loadData()
    }

    private func loadData() {
        if let actionsData = UserDefaults.standard.data(forKey: actionsKey),
           let actions = try? JSONDecoder().decode([CompletedAction].self, from: actionsData) {
            self.completedActions = actions
        }

        if let reflectionsData = UserDefaults.standard.data(forKey: reflectionsKey),
           let reflections = try? JSONDecoder().decode([SavedReflection].self, from: reflectionsData) {
            self.savedReflections = reflections
        }

        if let scrollData = UserDefaults.standard.data(forKey: scrollCountKey),
           let scrollCount = try? JSONDecoder().decode(DailyScrollCount.self, from: scrollData) {
            if scrollCount.date == DailyScrollCount.todayString() {
                self.dailyScrollCount = scrollCount
            } else {
                self.dailyScrollCount = DailyScrollCount()
            }
        }
    }

    func saveAction(_ action: CompletedAction) {
        completedActions.insert(action, at: 0)
        if let encoded = try? JSONEncoder().encode(completedActions) {
            UserDefaults.standard.set(encoded, forKey: actionsKey)
        }
    }

    func saveReflection(_ reflection: SavedReflection) {
        savedReflections.insert(reflection, at: 0)
        if let encoded = try? JSONEncoder().encode(savedReflections) {
            UserDefaults.standard.set(encoded, forKey: reflectionsKey)
        }
    }

    func incrementScrollCount() {
        if dailyScrollCount.date != DailyScrollCount.todayString() {
            dailyScrollCount = DailyScrollCount()
        }
        dailyScrollCount.count += 1
        if let encoded = try? JSONEncoder().encode(dailyScrollCount) {
            UserDefaults.standard.set(encoded, forKey: scrollCountKey)
        }
    }

    var todayActionsCount: Int {
        let calendar = Calendar.current
        return completedActions.filter { calendar.isDateInToday($0.completedAt) }.count
    }

    var todayReflectionsCount: Int {
        let calendar = Calendar.current
        return savedReflections.filter { calendar.isDateInToday($0.createdAt) }.count
    }
}
