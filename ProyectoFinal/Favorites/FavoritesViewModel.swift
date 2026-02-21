//
//  FavoritesViewModel.swift
//  ProyectoFinal
//
//  Created by Eduardo Cruz on 21/02/26.
//

import Foundation

class FavoritesViewModel: ObservableObject {
    private let favoriteCountryDataFileName = "favorite_country"
    private let favotiteCountryExtension = "json"
    
    @Published var favoriteCountries: [Country] = []
    
    init() {
        //favoriteCountries = loadFavorites()
    }
    
    func getList(){
        favoriteCountries = loadFavorites()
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
}
