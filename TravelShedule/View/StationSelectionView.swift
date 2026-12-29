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

    private var trimmedQuery: String {
        searchText.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    private var filteredStations: [String] {
        guard !trimmedQuery.isEmpty else {
            return viewModel.stations
        }
        return viewModel.stations.filter {
            $0.localizedCaseInsensitiveContains(trimmedQuery)
        }
    }

    var body: some View {
        ZStack {
            Color.whiteDay
                .ignoresSafeArea()

            VStack(spacing: 16) {
                SearchBar(
                    searchText: $searchText,
                    placeholder: "Введите запрос"
                )

                if filteredStations.isEmpty {
                    Spacer()
                    Text("Станция не найдена")
                        .font(.system(size: 24, weight: .bold))
                        .foregroundStyle(.blackDay)
                    Spacer()
                } else {
                    List(filteredStations, id: \.self) { station in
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
                        .listRowBackground(Color.whiteDay)
                        .listRowSeparator(.hidden)
                        .listRowInsets(EdgeInsets(
                            top: 0,
                            leading: 16,
                            bottom: 0,
                            trailing: 16
                        ))
                    }
                    .listStyle(.plain)
                    .scrollContentBackground(.hidden)
                    .background(Color.whiteDay)
                }
            }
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
