//
//  FilterCell.swift
//  TravelShedule
//
//  Created by Антон on 08.12.2026.
//

import SwiftUI

struct FilterCell: View {
    enum Style {
        case checkbox
        case radio
    }

    let title: String
    let isSelected: Bool
    var style: Style = .checkbox
    let onTap: () -> Void

    private var iconName: String {
        switch style {
        case .checkbox:
            return isSelected ? "checkmark.square.fill" : "square"
        case .radio:
            return isSelected ? "largecircle.fill.circle" : "circle"
        }
    }

    var body: some View {
        Button(action: onTap) {
            HStack {
                Text(title)
                    .font(.system(size: 17, weight: .regular))
                    .foregroundStyle(.blackDay)

                Spacer()

                Image(systemName: iconName)
                    .font(.system(size: 22))
                    .foregroundStyle(.blackDay)
            }
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    VStack(spacing: 16) {
        FilterCell(title: "Утро 06:00 - 12:00", isSelected: true, style: .checkbox, onTap: {})
        FilterCell(title: "Нет", isSelected: true, style: .radio, onTap: {})
        FilterCell(title: "Да", isSelected: false, style: .radio, onTap: {})
    }
    .padding()
}
