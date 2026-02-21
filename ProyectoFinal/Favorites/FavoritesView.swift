//
//  FavoritesView.swift
//  ProyectoFinal
//
//  Created by Eduardo Cruz on 21/02/26.
//

import SwiftUI

struct FavoritesView: View {
    
    @StateObject var viewModel = FavoritesViewModel()
    let columns = [GridItem(.flexible()), GridItem(.flexible())]

    var body: some View {
        ScrollView {
            LazyVGrid(columns: columns, spacing: 16) {
                ForEach(viewModel.favoriteCountries, id: \.self) { country in
                    NavigationLink(destination: TabBarView(country: country)) {
                        Image(country.nombre)
                            .resizable()
                            .frame(height: 150)
                            .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding()
        }.onAppear {
            viewModel.getList()
        }
    }
}

#Preview {
    FavoritesView()
}
