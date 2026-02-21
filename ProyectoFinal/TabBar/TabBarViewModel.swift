//
//  TabBarViewModel.swift
//  ProyectoFinal
//
//  Created by Eduardo Cruz on 21/02/26.
//

import SwiftUI

@MainActor
class TabBarViewModel: ObservableObject {
    private let favoriteCountryDataFileName = "favorite_country"
    private let favotiteCountryExtension = "json"
    var favorites : Set<Country> = []
    
    init(){
        favorites = Set(loadFavorites())
    }
    
    func addCountry(newElement: Country){
        favorites.insert(newElement)
        saveFavoritePokemon()
    }
    
    func loadFavorites() -> [Country] {
        guard let documentsURL = FileManager.default.urls(for: .documentDirectory,
                                                          in: .userDomainMask).first
        else {
            assertionFailure("Couldn't find documents directory")
            return []
        }
        
        let favoriteCountryURL = documentsURL.appending(component: "\(favoriteCountryDataFileName).\(favotiteCountryExtension)")
        
        if !FileManager.default.fileExists(atPath: favoriteCountryURL.path) {
            return []
        }
        
        do {
            let favoriteCountryData = try Data(contentsOf: favoriteCountryURL)
            let favoriteCountryList = try JSONDecoder().decode([Country].self,
                                                               from: favoriteCountryData)
            return favoriteCountryList
        } catch {
            assertionFailure("Couldn't load favorite pokemon \(error.localizedDescription)")
            return []
        }
    }
    
    func saveFavoritePokemon() {
        guard let documentsDirectory = FileManager.default.urls(for: .documentDirectory,
                                                                in: .userDomainMask).first
        else {
            return
        }
        
        let fileName = "\(favoriteCountryDataFileName).\(favotiteCountryExtension)"
        let fileURL = documentsDirectory.appending(component: fileName)
        
        let favoriteCountries = Array(favorites).sorted { $0.id > $1.id }
        
        do {
            let favoritedCountryData = try JSONEncoder().encode(favoriteCountries)
            
            let jsonFavoriteCountry = String(data: favoritedCountryData, encoding: .utf8)
            
            try jsonFavoriteCountry?.write(to: fileURL, atomically: true, encoding: .utf8)
        } catch {
        }
    }
}
