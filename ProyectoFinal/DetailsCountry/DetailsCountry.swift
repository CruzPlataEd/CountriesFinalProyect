//
//  DetailsCountry.swift
//  ProyectoFinal
//
//  Created by Eduardo Cruz on 21/02/26.
//

import SwiftUI
import _MapKit_SwiftUI

struct DetailsCountry: View {
    
    let country: Country
    @StateObject var viewModel: DetailsCountryViewModel
    let opciones = ["C°", "F°"]
    
    init(country: Country) {
        self.country = country
        _viewModel = StateObject(wrappedValue: DetailsCountryViewModel(getCountry: country))
    }
    
    var body: some View {
            VStack(alignment: .center, spacing: 20){
                Text(country.nombre).font(.title).bold()
                Text(viewModel.countryinformation?.location.name ?? "No data").font(.title).bold()
                Picker("Elige una opción", selection: $viewModel.selected) {
                    ForEach(opciones, id: \.self) { opcion in
                        Text(opcion).tag(opcion)
                    }
                }
                .onChange(of: viewModel.selected, initial: false) { oldValue, newValue in
                    Task {
                        await viewModel.changeTemperature(temp: newValue)
                    }
                }
                HStack(spacing: 50){
                    Image(systemName: viewModel.countryinformation?.current.isDay == 1 ? "sun.max.fill" : "moon.fill")
                    Text("\(viewModel.temperature)°").font(.title).bold()
                    Text("UV: \(viewModel.uvIndication)")
                }
                Text(viewModel.date)
                
                Map(position: $viewModel.position) {
                    Marker("Location", coordinate: CLLocationCoordinate2D(latitude: viewModel.lat, longitude: viewModel.lon))
                }
                .frame(width: 300, height: 300)
                .mapStyle(.standard)
                .mapControls {
                    MapUserLocationButton()
                    MapCompass()
                }
                Text("Last update: \(viewModel.lastUpdate)")
                
                .pickerStyle(.segmented)
                .padding()
            }
            .background(Color.cyan)
            .navigationTitle(country.nombre)
    }
}

#Preview{
    DetailsCountry(country: Country(id: 1, nombre: "Mexico"))
}
