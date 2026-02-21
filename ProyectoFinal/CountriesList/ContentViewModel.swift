//
//  ContentViewModel.swift
//  ProyectoFinal
//
//  Created by Eduardo Cruz on 21/02/26.
//

import Foundation

@MainActor
class ContentViewModel: ObservableObject {
    
    @Published var countries: [Country] = []
    
    private let locationDataFileName = "LocationList"
    private let locationDataFileExtension = "json"
    
    init(){
        countries = loadLocationData()
    }
    
    func loadLocationData() -> [Country] {
        guard let fileURL = Bundle.main.url(forResource: locationDataFileName,
                                            withExtension: locationDataFileExtension),
              let countryData = try? Data(contentsOf: fileURL),
              let countryList = try? JSONDecoder().decode([Country].self, from: countryData)
        else {
            return []
        }
        
        return countryList
    }
    
    func getName(country: Country) -> String{
        return country.nombre
    }
}
