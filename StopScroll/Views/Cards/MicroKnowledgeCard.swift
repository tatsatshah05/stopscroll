import SwiftUI

struct MicroKnowledgeCard: View {
    let item: FeedItem

    var body: some View {
        VStack(spacing: 48) {
            Spacer()

            VStack(spacing: 16) {
                Text("INSIGHT")
                    .font(.system(size: 11, weight: .medium, design: .monospaced))
                    .tracking(2)
                    .foregroundStyle(.tertiary)

                Text(item.content)
                    .font(.system(size: 22, weight: .light))
                    .multilineTextAlignment(.center)
                    .lineSpacing(6)
                    .padding(.horizontal, 32)
            }

            Spacer()
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(.systemBackground))
    }
}

#Preview {
    MicroKnowledgeCard(
        item: FeedItem(type: .microKnowledge, content: "Most decisions are reversible. Act accordingly.")
    )
}
