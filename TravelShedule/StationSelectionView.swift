//
//  StationSelectionView.swift
//  TravelShedule
//
//  Created by Антон on 06.12.2026.
//

import SwiftUI

struct StationSelectionView: View {
    let city: String

    @State private var searchText = ""
    @State private var viewModel = CitySelectionViewModel()
    @Binding var isSelectingFrom: Bool
    @Binding var fromStation: String
    @Binding var toStation: String
    @Binding var path: NavigationPath

    var body: some View {
        VStack(spacing: 16) {
            SearchBar(
                searchText: $searchText,
                placeholder: "Введите запрос"
            )

            List(viewModel.stations, id: \.self) { station in
                Button {
                    if isSelectingFrom {
                        fromStation = station
                    } else {
                        toStation = station
                    }
                    path = NavigationPath()
                } label: {
                    StationSelectionCell(station: station)
                }
                .listRowSeparator(.hidden)
                .listRowInsets(EdgeInsets(
                    top: 0,
                    leading: 16,
                    bottom: 0,
                    trailing: 16
                ))
            }
            .listStyle(.plain)
        }
        .navigationTitle("Выбор станции")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        StationSelectionView(
            city: "Москва",
            isSelectingFrom: .constant(true),
            fromStation: .constant(""),
            toStation: .constant(""),
            path: .constant(NavigationPath())
        )
    }
}
