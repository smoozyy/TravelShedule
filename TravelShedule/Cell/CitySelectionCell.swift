//
//  CitySelectionCell.swift
//  TravelShedule
//
//  Created by Антон on 06.12.2026.
//

import SwiftUI

struct CitySelectionCell: View {
    let city: String

    var body: some View {
        HStack {
            Text(city)
                .font(.system(size: 17, weight: .regular))
                

            Spacer()

            Image(systemName: "chevron.right")
                .font(.system(size: 24, weight: .medium))
                .foregroundStyle(.primary)
        }
        .frame(height: 60)
        .contentShape(Rectangle())
    }
}

#Preview {
    CitySelectionCell(city: "Москва")
}
