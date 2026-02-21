//
//  TabBarView.swift
//  ProyectoFinal
//
//  Created by Eduardo Cruz on 21/02/26.
//

import SwiftUI

struct TabBarView: View {
    
    @State var country: Country
    @StateObject var viewModel = TabBarViewModel()
    
    var body: some View {
        TabView {
            DetailsCountry(country: country)
                .tabItem {
                    Label("Ubicación", systemImage: "mappin")
                }
            FavoritesView()
                .tabItem {
                    Label("Favorites", systemImage: "star")
                }

        }
        .toolbar {
            ToolbarItem() {
                Button(action: {
                    viewModel.addCountry(newElement: country)
                }) {
                    Image(systemName: "star")
                }
            }
        }
    }
}
