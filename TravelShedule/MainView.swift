//
//  ContentView.swift
//  TravelShedule
//
//  Created by Антон on 21.11.2026.
//

import SwiftUI
import OpenAPIURLSession

struct MainView: View {
    // MARK: - Properties
    @State private var fromCity = ""
    @State private var fromStation = ""
    @State private var toCity = ""
    @State private var toStation = ""
    @State private var isSelectingFrom = true
    @State private var path = NavigationPath()

    private var fromTitle: String {
        if fromCity.isEmpty { return "Откуда" }
        if fromStation.isEmpty { return fromCity }
        return "\(fromCity) (\(fromStation))"
    }

    private var toTitle: String {
        if toCity.isEmpty { return "Куда" }
        if toStation.isEmpty { return toCity }
        return "\(toCity) (\(toStation))"
    }

    // MARK: - View
    var body: some View {
        NavigationStack(path: $path) {
            VStack {
                ZStack {
                    RoundedRectangle(cornerRadius: 20)
                        .fill(.blueUniversal)
                    HStack {
                        ZStack {
                            RoundedRectangle(cornerRadius: 20)
                                .fill(.white)
                            VStack(alignment: .leading, spacing: 28) {
                                Button {
                                    isSelectingFrom = true
                                    path.append(Route.citySelection)
                                } label: {
                                    Text(fromTitle)
                                        .foregroundStyle(fromCity.isEmpty ? .grayUniversal : .black)
                                        .font(.system(size: 17, weight: .regular))
                                }
                                Button {
                                    isSelectingFrom = false
                                    path.append(Route.citySelection)
                                } label: {
                                    Text(toTitle)
                                        .foregroundStyle(toCity.isEmpty ? .grayUniversal : .black)
                                        .font(.system(size: 17, weight: .regular))
                                }
                            }
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding(.leading, 16)
                        }
                        .frame(height: 96)
                        .padding(.horizontal, 16)

                        Button {
                            swap(&fromCity, &toCity)
                            swap(&fromStation, &toStation)
                        } label: {
                            Image(.mainViewChangeButton)
                                .frame(width: 36, height: 36)
                        }
                        .padding(.horizontal, 16)
                    }
                }
                .frame(height: 128)
                .padding(.horizontal, 16)
            }
            .navigationDestination(for: Route.self) { route in
                switch route {
                case .citySelection:
                    CitySelectionView(
                        isSelectingFrom: $isSelectingFrom,
                        fromCity: $fromCity,
                        toCity: $toCity,
                        path: $path
                    )
                case .stationSelection(let city):
                    StationSelectionView(
                        city: city,
                        isSelectingFrom: $isSelectingFrom,
                        fromStation: $fromStation,
                        toStation: $toStation,
                        path: $path
                    )
                }
            }
        }
    }
}

// MARK: - Preview
#Preview {
    MainView()
}
