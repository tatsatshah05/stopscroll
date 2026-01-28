import SwiftUI

struct MicroActionCard: View {
    let item: FeedItem
    let onComplete: () -> Void

    @State private var isCompleted = false

    var body: some View {
        VStack(spacing: 48) {
            Spacer()

            VStack(spacing: 16) {
                Text("ACTION")
                    .font(.system(size: 11, weight: .medium, design: .monospaced))
                    .tracking(2)
                    .foregroundStyle(.tertiary)

                Text(item.content)
                    .font(.system(size: 24, weight: .light))
                    .multilineTextAlignment(.center)
                    .lineSpacing(4)
                    .padding(.horizontal, 32)
            }

            Spacer()

            Button {
                withAnimation(.easeInOut(duration: 0.2)) {
                    isCompleted = true
                }
                let generator = UIImpactFeedbackGenerator(style: .light)
                generator.impactOccurred()
                onComplete()
            } label: {
                HStack(spacing: 8) {
                    if isCompleted {
                        Image(systemName: "checkmark")
                            .font(.system(size: 14, weight: .medium))
                    }
                    Text(isCompleted ? "Done" : "Mark Done")
                        .font(.system(size: 15, weight: .medium))
                }
                .foregroundStyle(isCompleted ? .white : .primary)
                .frame(width: 140, height: 48)
                .background(
                    RoundedRectangle(cornerRadius: 24)
                        .fill(isCompleted ? Color.primary : Color.clear)
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 24)
                        .strokeBorder(Color.primary.opacity(isCompleted ? 0 : 0.2), lineWidth: 1)
                )
            }
            .disabled(isCompleted)

            Spacer()
                .frame(height: 80)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(.systemBackground))
    }
}

#Preview {
    MicroActionCard(
        item: FeedItem(type: .microAction, content: "Take 3 deep breaths"),
        onComplete: {}
    )
}
