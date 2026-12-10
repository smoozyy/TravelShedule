//
//  ErrorView.swift
//  TravelShedule
//
//  Created by Антон on 09.12.2026.
//

import SwiftUI

enum ErrorType {
    case serverError
    case noInternetError

    var title: String {
        switch self {
        case .serverError:
            return "Ошибка сервера"
        case .noInternetError:
            return "Нет интернета"
        }
    }

    var imageResource: ImageResource {
        switch self {
        case .serverError:
            return .errorServerError
        case .noInternetError:
            return .errorNoInternet
        }
    }
}

struct ErrorView: View {
    let type: ErrorType

    var body: some View {
        VStack(spacing: 16) {
            Image(type.imageResource)
                .resizable()
                .scaledToFit()
                .frame(width: 223, height: 223)

            Text(type.title)
                .font(.system(size: 24, weight: .bold))
                .foregroundStyle(.blackDay)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.whiteDay.ignoresSafeArea())
    }
}

//MARK: - ViewModifier
struct ErrorOverlayModifier: ViewModifier {
    let error: ErrorType?

    func body(content: Content) -> some View {
        ZStack {
            content

            if let error {
                ErrorView(type: error)
            }
        }
    }
}

extension View {
    func errorOverlay(_ error: ErrorType?) -> some View {
        modifier(ErrorOverlayModifier(error: error))
    }
}


#Preview("Ошибка сервера") {
    ErrorView(type: .serverError)
}

#Preview("Нет интернета") {
    ErrorView(type: .noInternetError)
}
