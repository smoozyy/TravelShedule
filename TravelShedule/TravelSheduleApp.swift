//
//  TravelSheduleApp.swift
//  TravelShedule
//
//  Created by Антон on 21.11.2026.
//

import SwiftUI

@main
struct TravelSheduleApp: App {
    @AppStorage("isDarkTheme") private var isDarkTheme = false

    var body: some Scene {
        WindowGroup {
            TabBarView()                
        }
    }

}
