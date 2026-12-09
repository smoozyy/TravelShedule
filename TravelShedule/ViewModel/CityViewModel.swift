//
//  CityViewModel.swift
//  TravelShedule
//
//  Created by Антон on 03.12.2026.
//

import Foundation
import Combine
import SwiftUI

@Observable final class CitySelectionViewModel {
    //MARK: - Properties
    var cities: [String] = []
    var stations: [String] = []
    var routes: [TrainRoute]
    //MARK: - Init
    init() {
        self.cities = ["Москва", "Новосибирск", "Санкт-Петербург", "Новокузнецк", "Сочи"]
        self.stations = ["Киевский вокзал", "Курский вокзал", "Новокузнецкий вокзал", "Санкт-Петербургский вокзал"]
        let route1 = TrainRoute(
            carrier: .rzd,
            transferNote: "С пересадкой в Костроме",
            dateText: "14 января",
            departureTime: "22:30",
            durationText: "20 часов",
            arrivalTime: "08:15"
        )
        let route2 = TrainRoute(
            carrier: .fgk,
            transferNote: nil,
            dateText: "15 января",
            departureTime: "01:15",
            durationText: "9 часов",
            arrivalTime: "09:00"
        )
        let route3 = TrainRoute(
            carrier: .uralLogistics,
            transferNote: nil,
            dateText: "16 января",
            departureTime: "12:30",
            durationText: "9 часов",
            arrivalTime: "21:00"
        )
        let route4 = TrainRoute(
            carrier: .rzd,
            transferNote: "С пересадкой в Костроме",
            dateText: "17 января",
            departureTime: "22:30",
            durationText: "20 часов",
            arrivalTime: "08:15"
        )
        let route5 = TrainRoute(
            carrier: .rzd,
            transferNote: nil,
            dateText: "17 января",
            departureTime: "21:00",
            durationText: "11 часов",
            arrivalTime: "08:00"
        )
        self.routes = [route1, route2, route3, route4, route5]
    }
}


