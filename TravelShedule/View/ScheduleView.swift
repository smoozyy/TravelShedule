//
//  ContentView.swift
//  TravelShedule
//
//  Created by Антон on 21.11.2026.
//

import SwiftUI
import OpenAPIURLSession

struct ScheduleView: View {
    // MARK: - Properties
    @AppStorage("isDarkTheme") private var isDarkTheme = false

    @State private var fromCity = ""
    @State private var fromStation = ""
    @State private var toCity = ""
    @State private var toStation = ""
    @State private var isSelectingFrom = true
    @State private var path = NavigationPath()

    @State private var selectedTimeSlots: Set<String> = []
    @State private var selectedTransfer: String? = nil

    @State private var viewedCategoryIDs: Set<Int> = []
    @State private var activeStorySession: StorySession?

    private var hasActiveFilters: Bool {
        !selectedTimeSlots.isEmpty || selectedTransfer != nil
    }

    private var isSearchButtonActive: Bool {
        !fromCity.isEmpty && !fromStation.isEmpty &&
        !toCity.isEmpty && !toStation.isEmpty
    }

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
            ZStack {
                Color.whiteDay
                    .ignoresSafeArea()

                VStack(spacing: 16) {
                    StoriesStripView(viewedCategoryIDs: viewedCategoryIDs) { session in
                        activeStorySession = session
                    }
                    .padding(.top, 24) //[span_1](start_span)[span_1](end_span)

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
                                    .frame(width: 24, height: 24)
                                    .background(Circle()
                                        .fill(Color.whiteUniversal)
                                        .frame(width: 36, height: 36)
                                    )
                            }
                            .padding(.horizontal, 16)
                        }
                    }
                    .frame(height: 128)
                    .padding(.horizontal, 16)

                    if isSearchButtonActive {
                        ZStack {
                            RoundedRectangle(cornerRadius: 16)
                                .frame(height: 60)
                                .padding(16)
                                .padding(.horizontal, 112.5)
                                .foregroundStyle(.blueUniversal)
                            Button {
                                path.append(Route.listOfCarriers)
                            } label: {
                                Text("Найти")
                                    .font(.system(size: 17, weight: .bold))
                                    .foregroundStyle(.whiteUniversal)
                            }
                        }
                    }

                    Spacer()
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
                    case .listOfCarriers:
                        ListOfCarriersView(
                            path: $path,
                            fromTitle: fromTitle,
                            toTitle: toTitle,
                            hasActiveFilters: hasActiveFilters
                        )
                    case .filters:
                        FiltersView(
                            path: $path,
                            selectedTimeSlots: $selectedTimeSlots,
                            selectedTransfer: $selectedTransfer
                        )
                    }
                }
            }
            .fullScreenCover(item: $activeStorySession) { session in
                ContentView(
                    stories: session.category.makeStories(),
                    initialIndex: session.initialIndex,
                    onFinish: {
                        viewedCategoryIDs.insert(session.category.id)
                    }
                )
            }
            .preferredColorScheme(isDarkTheme ? .dark : .light)
        }
    }
}

// MARK: - Preview
#Preview {
    ScheduleView()
}
