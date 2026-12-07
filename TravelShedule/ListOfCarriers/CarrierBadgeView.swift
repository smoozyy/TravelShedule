//
//  CarrierBadgeView.swift
//  TravelShedule
//
//  Created by Антон on 06.12.2026.
//

import SwiftUI

struct CarrierBadgeView: View {
    let route: TrainRoute
    var body: some View {
        VStack {
            route.carrier.companyImage
        }
        .frame(width: 38, height: 38)

    }
    
}

#Preview {
    CarrierBadgeView(
        route: TrainRoute(
            carrier: .rzd,
            transferNote: nil,
            dateText: "6 декабря",
            departureTime: "12:30",
            durationText: "5 ч 20 мин",
            arrivalTime: "17:50"
        )
    )
}
