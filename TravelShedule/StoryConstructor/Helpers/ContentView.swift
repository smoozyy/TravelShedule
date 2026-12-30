import SwiftUI

struct ContentView: View {
    let stories: [Story]
    let onFinish: () -> Void

    @State private var currentStoryIndex: Int
    @Environment(\.dismiss) private var dismiss

    init(
        stories: [Story],
        initialIndex: Int = 0,
        onFinish: @escaping () -> Void = {}
    ) {
        self.stories = stories
        self.onFinish = onFinish
        self._currentStoryIndex = State(initialValue: initialIndex)
    }

    var body: some View {
        ZStack(alignment: .topTrailing) {
            StoriesView(
                stories: stories,
                currentStoryIndex: $currentStoryIndex,
                onFinish: {
                    onFinish()
                    dismiss()
                }
            )

            Button {
                onFinish()
                dismiss()
            } label: {
                Image("CloseButton")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 44, height: 44)
            }
            .padding(.top, 57)
            .padding(.trailing, 12)
        }
    }
}
