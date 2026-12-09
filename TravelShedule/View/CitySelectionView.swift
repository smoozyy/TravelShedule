//
//  CitySelectionView.swift
//  TravelShedule
//
//  Created by Антон on 03.12.2026.
//

import SwiftUI

struct CitySelectionView: View {
    @State private var searchText = ""
    @State private var viewModel = CitySelectionViewModel()
    @Binding var isSelectingFrom: Bool
    @Binding var fromCity: String
    @Binding var toCity: String
    @Binding var path: NavigationPath

    private var trimmedQuery: String {
        searchText.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    private var filteredCities: [String] {
        guard !trimmedQuery.isEmpty else {
            return viewModel.cities
        }
        return viewModel.cities.filter {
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

                if filteredCities.isEmpty {
                    Spacer()
                    Text("Город не найден")
                        .font(.system(size: 24, weight: .bold))
                        .foregroundStyle(.blackDay)
                    Spacer()
                } else {
                    List(filteredCities, id: \.self) { city in
                        Button {
                            if isSelectingFrom {
                                fromCity = city
                            } else {
                                toCity = city
                            }
                            path.append(Route.stationSelection(city: city))
                        } label: {
                            CitySelectionCell(city: city)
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
        .navigationTitle("Выбор города")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        CitySelectionView(
            isSelectingFrom: .constant(true),
            fromCity: .constant(""),
            toCity: .constant(""),
            path: .constant(NavigationPath())
        )
    }
}
