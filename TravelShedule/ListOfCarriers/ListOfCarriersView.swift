//
//  ListOfCarriersView.swift
//  TravelShedule
//
//  Created by Антон on 08.12.2026.
//

import SwiftUI

struct ListOfCarriersView: View {
    // MARK: - Properties
    @State var viewModel = CitySelectionViewModel()
    @Binding var path: NavigationPath
    let fromTitle: String
    let toTitle: String
    var hasActiveFilters: Bool = false

    var body: some View {
        ZStack(alignment: .bottom) {
            Color.whiteDay
                .ignoresSafeArea()
            if viewModel.routes.isEmpty {
                VStack(alignment: .leading) {
                    Text("\(fromTitle) → \(toTitle)")
                        .font(.system(size: 24, weight: .bold))
                        .foregroundStyle(.blackDay)
                        .lineSpacing(3)
                        .fixedSize(horizontal: false, vertical: true)
                        .padding(.horizontal, 16)
                        .padding(.top, 16)

                    Spacer()

                    Text("Вариантов нет")
                        .font(.system(size: 24, weight: .bold))
                        .foregroundStyle(.blackDay)
                        .frame(maxWidth: .infinity, alignment: .center)

                    Spacer()
                }
                .padding(.bottom, 104)
            } else {
                ScrollView(showsIndicators: false) {
                    VStack(alignment: .leading, spacing: 20) {
                        Text("\(fromTitle) → \(toTitle)")
                            .font(.system(size: 24, weight: .bold))
                            .foregroundStyle(.blackDay)
                            .lineSpacing(3)
                            .fixedSize(horizontal: false, vertical: true)

                        VStack(spacing: 14) {
                            ForEach(viewModel.routes) { route in
                                RouteCardView(route: route)
                                    .onTapGesture {
                                        
                                    }
                            }
                        }
                    }
                    .padding(.horizontal, 16)
                    .padding(.top, 16)
                    .padding(.bottom, 104)
                }
            }

            Button {
                path.append(Route.filters)
            } label: {
                HStack(spacing: 4) {
                    Text("Уточнить время")
                        .font(.system(size: 17, weight: .bold))
                        .foregroundStyle(.whiteUniversal)

                    if hasActiveFilters {
                        Circle()
                            .fill(.redUniversal)
                            .frame(width: 8, height: 8)
                    }
                }
                .frame(maxWidth: .infinity)
                .frame(height: 60)
                .background(
                    RoundedRectangle(cornerRadius: 16, style: .continuous)
                        .fill(.blueUniversal)
                )
            }
            .padding(.horizontal, 16)
            .padding(.bottom, 24)
        }
    }
}

#Preview {
    ListOfCarriersView(
        path: .constant(NavigationPath()),
        fromTitle: "Москва (Ярославский вокзал)",
        toTitle: "Санкт Петербург (Балтийский вокзал)",
        hasActiveFilters: true
    )
}
