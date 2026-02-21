//
//  ContentView.swift
//  ProyectoFinal
//
//  Created by Eduardo Cruz on 21/02/26.
//

import SwiftUI

struct ContentView: View {
    
    @StateObject var viewModel = ContentViewModel()
    
    var body: some View {
        NavigationStack {
            VStack {
                List{
                    ForEach (viewModel.countries, id: \.self) { country in
                        NavigationLink(destination: TabBarView(country: country)) {
                            HStack(spacing: 50){
                                Text(country.nombre)
                                Image(country.nombre)
                                    .resizable()
                                    .frame(width: 110, height: 80)
                                    .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                            }.padding()
                        }.buttonStyle(.plain)
                    }
                }
            }
            .padding().navigationTitle("Countries")
            
        }
    }
}

#Preview {
    ContentView()
}
