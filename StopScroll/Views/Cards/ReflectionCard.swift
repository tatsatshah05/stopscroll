import SwiftUI

struct ReflectionCard: View {
    let item: FeedItem
    let onSave: (String) -> Void

    @State private var responseText = ""
    @State private var isSaved = false
    @FocusState private var isTextFieldFocused: Bool

    private let characterLimit = 280

    var body: some View {
        VStack(spacing: 32) {
            Spacer()

            VStack(spacing: 16) {
                Text("REFLECT")
                    .font(.system(size: 11, weight: .medium, design: .monospaced))
                    .tracking(2)
                    .foregroundStyle(.tertiary)

                Text(item.content)
                    .font(.system(size: 22, weight: .light))
                    .multilineTextAlignment(.center)
                    .lineSpacing(6)
                    .padding(.horizontal, 32)
            }

            VStack(spacing: 12) {
                TextField("", text: $responseText, axis: .vertical)
                    .font(.system(size: 16, weight: .regular))
                    .lineLimit(4...6)
                    .padding(16)
                    .background(
                        RoundedRectangle(cornerRadius: 12)
                            .fill(Color(.secondarySystemBackground))
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .strokeBorder(Color.primary.opacity(0.05), lineWidth: 1)
                    )
                    .focused($isTextFieldFocused)
                    .disabled(isSaved)
                    .onChange(of: responseText) { _, newValue in
                        if newValue.count > characterLimit {
                            responseText = String(newValue.prefix(characterLimit))
                        }
                    }

                HStack {
                    Text("\(responseText.count)/\(characterLimit)")
                        .font(.system(size: 12, weight: .regular, design: .monospaced))
                        .foregroundStyle(.tertiary)

                    Spacer()
                }
            }
            .padding(.horizontal, 24)

            Button {
                guard !responseText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else { return }
                withAnimation(.easeInOut(duration: 0.2)) {
                    isSaved = true
                }
                isTextFieldFocused = false
                let generator = UIImpactFeedbackGenerator(style: .light)
                generator.impactOccurred()
                onSave(responseText)
            } label: {
                HStack(spacing: 8) {
                    if isSaved {
                        Image(systemName: "checkmark")
                            .font(.system(size: 14, weight: .medium))
                    }
                    Text(isSaved ? "Saved" : "Save")
                        .font(.system(size: 15, weight: .medium))
                }
                .foregroundStyle(isSaved ? .white : .primary)
                .frame(width: 120, height: 48)
                .background(
                    RoundedRectangle(cornerRadius: 24)
                        .fill(isSaved ? Color.primary : Color.clear)
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 24)
                        .strokeBorder(Color.primary.opacity(isSaved ? 0 : 0.2), lineWidth: 1)
                )
            }
            .disabled(isSaved || responseText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
            .opacity(responseText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty && !isSaved ? 0.4 : 1)

            Spacer()
                .frame(height: 60)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(.systemBackground))
        .onTapGesture {
            isTextFieldFocused = false
        }
    }
}

#Preview {
    ReflectionCard(
        item: FeedItem(type: .reflection, content: "What are you avoiding right now?", prompt: "What are you avoiding right now?"),
        onSave: { _ in }
    )
}
