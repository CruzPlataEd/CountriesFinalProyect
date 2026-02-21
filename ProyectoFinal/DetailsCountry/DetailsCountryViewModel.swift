//
//  DetailsCountryViewModel.swift
//  ProyectoFinal
//
//  Created by Eduardo Cruz on 21/02/26.
//

import Foundation
import MapKit
import _MapKit_SwiftUI

@MainActor
class DetailsCountryViewModel: ObservableObject {
    @Published var countryinformation: CountryResponse?
    var errorMessage: String?
    @Published var selected: String = "C°"
    @Published var temperature: String = ""
    @Published var uvIndication: String = ""
    @Published var date: String = ""
    @Published var position: MapCameraPosition = .region(MKCoordinateRegion(
            center: CLLocationCoordinate2D(latitude: 19.4326, longitude: -99.1332),
            span: MKCoordinateSpan(latitudeDelta: 0.05, longitudeDelta: 0.05)
        ))
    @Published var lat: Double = 0
    @Published var lon: Double = 0
    @Published var lastUpdate: String = ""
    
    init(getCountry: Country){
        Task {
            await getCountryInfo(country: getCountry)
        }
    }
    
    func getCountryInfo(country: Country) async{
        do {
            let response = try await CountryService().getCountryInfo(nameCountry: country.nombre)
            if let response {
                countryinformation = response
                temperature = "\(response.current.tempC)"
                uvIndication = "\(response.current.uv)"
                date = "\(response.location.localtime)"
                position = .region(MKCoordinateRegion(
                    center: CLLocationCoordinate2D(latitude: response.location.lat, longitude: response.location.lon),
                    span: MKCoordinateSpan(latitudeDelta: 10, longitudeDelta: 10)
                ))
                lat = response.location.lat
                lon = response.location.lon
                lastUpdate = "\(response.current.lastUpdated)"
            }
        } catch {
            errorMessage = "Error al obtener al usuario"
        }
    }
    
    func changeTemperature(temp: String)async {
        if(temp == "F°"){
            temperature = "\(countryinformation!.current.tempF)"
        }else{
            temperature = "\(countryinformation!.current.tempC)"
        }
        
        
    }
}
