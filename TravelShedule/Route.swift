//
//  Route.swift
//  TravelShedule
//
//  Created by Антон on 07.12.2026.
//

import Foundation

enum Route: Hashable {
    case citySelection
    case stationSelection(city: String)
    case listOfCarriers
    case filters
}
