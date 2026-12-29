//
//  FiltersView.swift
//  TravelShedule
//
//  Created by Антон on 08.12.2026.
//

import SwiftUI

struct FiltersView: View {
    @Binding var path: NavigationPath
    @Binding var selectedTimeSlots: Set<String>
    @Binding var selectedTransfer: String?

    private let timeSlots = [
        "Утро 06:00 - 12:00",
        "День 12:00 - 18:00",
        "Вечер 18:00 - 00:00",
        "Ночь 00:00 - 06:00"
    ]
    private let transferOptions = [
        "Да",
        "Нет"
    ]

    var body: some View {
        ZStack {
            Color.whiteDay
                .ignoresSafeArea()

            VStack(spacing: 0) {
                List {
                    Section {
                        ForEach(timeSlots, id: \.self) { slot in
                            FilterCell(
                                title: slot,
                                isSelected: selectedTimeSlots.contains(slot),
                                style: .checkbox
                            ) {
                                toggle(slot, in: &selectedTimeSlots)
                            }
                            .listRowBackground(Color.whiteDay)
                            .listRowSeparator(.hidden)
                            .listRowInsets(EdgeInsets(top: 12, leading: 16, bottom: 12, trailing: 16))
                        }
                    } header: {
                        Text("Время отправления")
                            .font(.system(size: 24, weight: .bold))
                            .foregroundStyle(.blackDay)
                            .textCase(nil)
                            .listRowInsets(EdgeInsets(top: 0, leading: 16, bottom: 8, trailing: 16))
                    }

                    Section {
                        ForEach(transferOptions, id: \.self) { option in
                            FilterCell(
                                title: option,
                                isSelected: selectedTransfer == option,
                                style: .radio
                            ) {
                                selectedTransfer = option
                            }
                            .listRowBackground(Color.whiteDay)
                            .listRowSeparator(.hidden)
                            .listRowInsets(EdgeInsets(top: 12, leading: 16, bottom: 12, trailing: 16))
                        }
                    } header: {
                        Text("Показывать варианты с пересадками")
                            .font(.system(size: 24, weight: .bold))
                            .foregroundStyle(.blackDay)
                            .textCase(nil)
                            .listRowInsets(EdgeInsets(top: 16, leading: 16, bottom: 8, trailing: 16))
                    }
                }
                .listStyle(.plain)
                .scrollContentBackground(.hidden)
                .background(Color.whiteDay)
                .navigationBarTitleDisplayMode(.inline)

                Button {
                    if !path.isEmpty {
                        path.removeLast()
                    }
                } label: {
                    Text("Применить")
                        .font(.system(size: 17, weight: .bold))
                        .foregroundStyle(.whiteUniversal)
                        .frame(maxWidth: .infinity)
                        .frame(height: 60)
                        .background(
                            RoundedRectangle(cornerRadius: 16, style: .continuous)
                                .fill(.blueUniversal)
                        )
                }
            }
            .padding(.horizontal, 16)
            .padding(.bottom, 24)
        }
    }

    private func toggle(_ item: String, in set: inout Set<String>) {
        if set.contains(item) {
            set.remove(item)
        } else {
            set.insert(item)
        }
    }
}

#Preview {
    NavigationStack {
        FiltersView(
            path: .constant(NavigationPath()),
            selectedTimeSlots: .constant([]),
            selectedTransfer: .constant(nil)
        )
    }
}
