//
//  Model.swift
//  TravelShedule
//
//  Created by Антон on 03.12.2026.
//

import SwiftUI

struct TrainRoute: Identifiable {
    let id = UUID()
    let carrier: Carrier
    let transferNote: String?
    let dateText: String
    let departureTime: String
    let durationText: String
    let arrivalTime: String

    enum Carrier {
        case rzd
        case fgk
        case uralLogistics

        var title: String {
            switch self {
            case .rzd: return "РЖД"
            case .fgk: return "ФГК"
            case .uralLogistics: return "Урал логистика"
            }
        }
        
        var companyImage: Image {
            switch self {
            case .rzd: return Image(.RZD)
            case .fgk: return Image(.FGK)
            case .uralLogistics: return Image(.logistics)
            }
        }
    }
}
