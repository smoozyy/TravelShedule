//
//  RouteCardView.swift
//  TravelShedule
//
//  Created by Антон on 06.12.2026.
//

import SwiftUI

struct RouteCardView: View {
    let route: TrainRoute
    
    var body: some View {
        VStack(spacing: 16) {
            HStack(alignment: .top, spacing: 12) {
                CarrierBadgeView(route: route)
                
                VStack(alignment: .leading) {
                    Text(route.carrier.title)
                        .font(.system(size: 17, weight: .regular))
                        .foregroundStyle(.blackUniversal)
                    
                    if let note = route.transferNote {
                        Text(note)
                            .font(.system(size: 12, weight: .regular))
                            .foregroundStyle(.redUniversal)
                    }
                }
                
                Spacer()
                
                Text(route.dateText)
                    .font(.system(size: 14, weight: .regular))
                    .foregroundStyle(.blackUniversal)
            }
            HStack(spacing: 10) {
                Text(route.departureTime)
                    .font(.system(size: 17, weight: .regular))
                    .foregroundStyle(.blackUniversal)
                    .monospacedDigit()
                
                Rectangle()
                    .fill(.grayUniversal)
                    .frame(height: 1)
                
                Text(route.durationText)
                    .font(.system(size: 12, weight: .regular))
                    .foregroundStyle(.blackUniversal)
                    .fixedSize()
                
                Rectangle()
                    .fill(.grayUniversal)
                    .frame(height: 1)
                
                Text(route.arrivalTime)
                    .font(.system(size: 19, weight: .regular))
                    .foregroundStyle(Color(white: 0.15))
                    .monospacedDigit()
            }
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .fill(.lightGrayForCard)
        )
    }
}

#Preview {
    RouteCardView(route:.init(carrier: .rzd, transferNote: "Пересадка в Костроме", dateText: "17.01.26", departureTime: "15:00", durationText: "10 часов", arrivalTime: "01:00"))
}
