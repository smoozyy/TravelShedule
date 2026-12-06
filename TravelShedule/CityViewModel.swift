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
    //MARK: - Init
    init() {
        self.cities = ["Москва", "Новосибирск", "Санкт-Петербург", "Новокузнецк", "Сочи"]
    }
}


