import SwiftUI

struct FeedView: View {
    @EnvironmentObject private var dataStore: DataStore

    @State private var feedItems: [FeedItem] = []
    @State private var currentIndex: Int = 0

    private let batchSize = 10
    private let preloadThreshold = 3

    var body: some View {
        GeometryReader { geometry in
            TabView(selection: $currentIndex) {
                ForEach(Array(feedItems.enumerated()), id: \.element.id) { index, item in
                    cardView(for: item)
                        .frame(width: geometry.size.width, height: geometry.size.height)
                        .tag(index)
                }
            }
            .tabViewStyle(.page(indexDisplayMode: .never))
            .ignoresSafeArea()
            .onChange(of: currentIndex) { oldValue, newValue in
                if newValue > oldValue {
                    dataStore.incrementScrollCount()
                }
                if newValue >= feedItems.count - preloadThreshold {
                    loadMoreItems()
                }
            }
        }
        .onAppear {
            if feedItems.isEmpty {
                feedItems = FeedGenerator.generateBatch(count: batchSize)
            }
        }
    }

    @ViewBuilder
    private func cardView(for item: FeedItem) -> some View {
        switch item.type {
        case .microAction:
            MicroActionCard(item: item) {
                let action = CompletedAction(content: item.content)
                dataStore.saveAction(action)
            }

        case .microKnowledge:
            MicroKnowledgeCard(item: item)

        case .reflection:
            ReflectionCard(item: item) { response in
                let reflection = SavedReflection(prompt: item.prompt ?? item.content, response: response)
                dataStore.saveReflection(reflection)
            }
        }
    }

    private func loadMoreItems() {
        let newItems = FeedGenerator.generateBatch(count: batchSize)
        feedItems.append(contentsOf: newItems)
    }
}

#Preview {
    FeedView()
        .environmentObject(DataStore())
}
