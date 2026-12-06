//
//  CitySelectionView.swift
//  TravelShedule
//
//  Created by Антон on 03.12.2026.



import SwiftUI

struct CitySelectionView: View {
    @State private var searchText = ""
    @State private var viewModel = CitySelectionViewModel()

    var body: some View {
        VStack(spacing: 16) {
            SearchBar(
                searchText: $searchText,
                placeholder: "Введите запрос"
            )

            List(viewModel.cities, id: \.self) { city in
                CitySelectionCell(city: city)
                    .listRowSeparator(.hidden)
                    .listRowInsets(EdgeInsets(
                            top: 0,
                            leading: 16,
                            bottom: 0,
                            trailing: 16
                        )
                    )
            }
            .listStyle(.plain)
        }
        .navigationTitle("Выбор города")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        CitySelectionView()
    }
}
