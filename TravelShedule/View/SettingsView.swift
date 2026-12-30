//
//  SettingsView.swift
//  TravelShedule
//
//  Created by Антон on 08.12.2026.
//

import SwiftUI

struct SettingsView: View {
    var errorType: ErrorType? = nil
    @AppStorage("isDarkTheme") private var isDarkTheme = false

    var body: some View {
        NavigationStack {
            if let errorType {
                ErrorView(type: errorType)
            } else {
                VStack(spacing: 0) {
                    VStack(spacing: 0) {
                        Toggle(isOn: $isDarkTheme) {
                            Text("Темная тема")
                                .font(.system(size: 17, weight: .regular))
                                .foregroundStyle(.blackDay)
                        }
                        .tint(.blueUniversal)
                        .frame(height: 60)

                        NavigationLink {

                            Text("Пользовательское соглашение")
                        } label: {
                            HStack {
                                Text("Пользовательское соглашение")
                                    .font(.system(size: 17, weight: .regular))
                                    .foregroundStyle(.blackDay)

                                Spacer()

                                Image(systemName: "chevron.right")
                                    .font(.system(size: 17, weight: .semibold))
                                    .foregroundStyle(.blackDay)
                            }
                            .frame(height: 60)
                            .contentShape(Rectangle())
                        }
                    }
                    .padding(.top, 24)

                    Spacer()

                    VStack(spacing: 16) {
                        Text("Приложение использует API «Яндекс.Расписания»")
                        Text("Версия 1.0 (beta)")
                    }
                    .font(.system(size: 12, weight: .regular))
                    .foregroundStyle(.blackDay)
                    .multilineTextAlignment(.center)
                    .padding(.bottom, 24)
                }
                .padding(.horizontal, 16)
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .background(Color.whiteDay.ignoresSafeArea())
            }
        }
    }
}

#Preview("Обычный экран") {
    SettingsView()
}

#Preview("Ошибка сервера") {
    SettingsView(errorType: .serverError)
}

#Preview("Нет интернета") {
    SettingsView(errorType: .noInternetError)
}
