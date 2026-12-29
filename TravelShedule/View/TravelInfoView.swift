//
//  TravelInfoView.swift
//  TravelShedule
//
//  Created by Антон on 24.12.2026.
//

import SwiftUI

struct TravelInfoView: View {
    @Binding var path: NavigationPath
    var body: some View {
        ZStack {
            Color.whiteDay
                .ignoresSafeArea()
            VStack {
                Image(.RZD)
                    .padding(16)
                    .frame(height: 104)
                
                VStack(alignment: .leading) {
                    
                    Text("ОАО <<РЖД>>")
                        .font(.system(size: 24, weight: .bold))
                        .frame(alignment: .leading)
                        .padding(16)
                    Text("E-mail")
                    Text("kgkoege@yandex.ru")
                    Text("Телефон")
                    Text("7960695469654")
                        .foregroundStyle(.blueUniversal)
                    
                    
                    
                }
            }
        }
        .navigationTitle("Информация о перевозчике")
        .navigationBarTitleDisplayMode(.inline)
        
    }
}

#Preview {
    NavigationStack {
        TravelInfoView(path: .constant(NavigationPath()))
    }
}
