//
//  StoryStripView.swift
//  TravelShedule
//
//  Created by Антон on 29.12.2026.
//

import SwiftUI

struct StorySession: Identifiable {
    let id = UUID()
    let category: StoryCategory
    let initialIndex: Int
}

struct StoriesStripView: View {
    let viewedCategoryIDs: Set<Int>
    let onSelect: (StorySession) -> Void

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            LazyHStack(spacing: 12) {
                ForEach(StoryCategory.allCases) { category in
                    let isViewed = viewedCategoryIDs.contains(category.id)
                    Button {
                        onSelect(StorySession(category: category, initialIndex: 0))
                    } label: {
                        StoryCategoryCard(category: category, isViewed: isViewed)
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(.horizontal, 16)
        }
        .frame(height: 140)
    }
}

private struct StoryCategoryCard: View {
    let category: StoryCategory
    let isViewed: Bool

    private let outerRadius: CGFloat = 16
    private let borderWidth: CGFloat = 4

    var body: some View {
        let inset = isViewed ? 0 : borderWidth

        ZStack(alignment: .bottomLeading) {
            Image(category.ownImages[0])
                .resizable()
                .scaledToFill()
                .frame(width: 92 - inset * 2, height: 140 - inset * 2)
                .clipped()
                .opacity(isViewed ? 0.5 : 1.0)

            LinearGradient(
                colors: [.clear, .black.opacity(0.65)],
                startPoint: .top,
                endPoint: .bottom
            )

            Text("Text Text Text Text Text Text")
                .font(.caption)
                .foregroundStyle(.white)
                .lineLimit(3)
                .multilineTextAlignment(.leading)
                .padding(8)
        }
        .frame(width: 92 - inset * 2, height: 140 - inset * 2)
        .clipShape(RoundedRectangle(cornerRadius: max(outerRadius - inset, 0)))
        .clipped()
        .padding(inset)
        .frame(width: 92, height: 140)
        .overlay {
            if !isViewed {
                RoundedRectangle(cornerRadius: outerRadius)
                    .strokeBorder(Color.blueUniversal, lineWidth: borderWidth)
            }
        }
    }
}
