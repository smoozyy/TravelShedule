//
//  TabBarView.swift
//  TravelShedule
//
//  Created by Антон on 08.12.2026.
//

import SwiftUI

struct TabBarView: View {
    private enum Tab {
        case schedule
        case settings
    }

    @State private var selectedTab: Tab = .schedule

    var body: some View {
        TabView(selection: $selectedTab) {
            ScheduleView()
                .tabItem {
                    Image(selectedTab == .schedule ? .scheduleIconActive : .scheduleInactive)
                }
                .tag(Tab.schedule)

            SettingsView()
                .tabItem {
                    Image(selectedTab == .settings ? .settingsIconActive : .settingsIconInactive)
                }
                .tag(Tab.settings)
        }
    }
}


#Preview {
    TabBarView()
}
