import SwiftUI

struct Story: Identifiable {
    let id: Int
    let backgroundImage: String
    let title: String
    let description: String
}

enum StoryCategory: Int, CaseIterable, Identifiable {
    case c1 = 0, c2, c3, c4, c5, c6, c7, c8, c9

    var id: Int { rawValue }

    var ownImages: [String] {
        let base = rawValue * 2
        return ["Story\(base + 1)", "Story\(base + 2)"]
    }

    var next: StoryCategory {
        let all = Self.allCases
        return all[(rawValue + 1) % all.count]
    }

    func makeStories(
        title: String = "Text Text Text",
        description: String = "Text Text Text Text Text"
    ) -> [Story] {
        let images = ownImages + [next.ownImages[0]]

        return images.enumerated().map { index, name in
            Story(
                id: rawValue * 10 + index,
                backgroundImage: name,
                title: title,
                description: description
            )
        }
    }
}
