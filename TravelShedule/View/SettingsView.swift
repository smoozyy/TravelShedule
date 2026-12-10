//
//  SettingsView.swift
//  TravelShedule
//
//  Created by Антон on 08.12.2026.
//

import SwiftUI

struct SettingsView: View {
    var errorType: ErrorType? = nil

    var body: some View {
        NavigationStack {
            if let errorType {
                ErrorView(type: errorType)
            } else {
                VStack {
                    Text("Настройки")
                        .font(.system(size: 24, weight: .bold))
                        .foregroundStyle(.blackDay)
                }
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
