//
//  ContentView.swift
//  TravelShedule
//
//  Created by Антон on 21.11.2026.
//

import SwiftUI
import OpenAPIURLSession

struct ContentView: View {
    var body: some View {
        NavigationStack {
            VStack {
                ZStack{
                    RoundedRectangle(cornerRadius:20)
                        .fill(.blueUniversal)
                    HStack {
                        ZStack {
                            RoundedRectangle(cornerRadius: 20)
                                .fill(.white)
                            VStack{
                                NavigationLink("Откуда"){
                                    CitySelectionView()
                                }
                            }
                        }
                        .frame(height:96)
                        .padding(.horizontal, 16)
                        Button(action: {}) {
                            Image(.mainViewChangeButton)
                                .frame(width: 36, height: 36)
                        }
                        .padding(.horizontal, 16)
                    }
                }
                .frame(height:128)
                .padding(.horizontal, 16)
            }
            
        }
        
    }
}

#Preview {
    ContentView()
}

