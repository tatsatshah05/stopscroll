import Foundation

enum FeedItemType: String, Codable {
    case microAction
    case microKnowledge
    case reflection
}

struct FeedItem: Identifiable, Equatable {
    let id: UUID
    let type: FeedItemType
    let content: String
    let prompt: String?

    init(id: UUID = UUID(), type: FeedItemType, content: String, prompt: String? = nil) {
        self.id = id
        self.type = type
        self.content = content
        self.prompt = prompt
    }

    static func == (lhs: FeedItem, rhs: FeedItem) -> Bool {
        lhs.id == rhs.id
    }
}

struct CompletedAction: Codable, Identifiable {
    let id: UUID
    let content: String
    let completedAt: Date

    init(id: UUID = UUID(), content: String, completedAt: Date = Date()) {
        self.id = id
        self.content = content
        self.completedAt = completedAt
    }
}

struct SavedReflection: Codable, Identifiable {
    let id: UUID
    let prompt: String
    let response: String
    let createdAt: Date

    init(id: UUID = UUID(), prompt: String, response: String, createdAt: Date = Date()) {
        self.id = id
        self.prompt = prompt
        self.response = response
        self.createdAt = createdAt
    }
}

struct DailyScrollCount: Codable {
    let date: String
    var count: Int

    init(date: String = Self.todayString(), count: Int = 0) {
        self.date = date
        self.count = count
    }

    static func todayString() -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        return formatter.string(from: Date())
    }
}
