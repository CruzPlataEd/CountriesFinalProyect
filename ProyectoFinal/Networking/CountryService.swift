//
//  CountryService.swift
//  ProyectoFinal
//
//  Created by Eduardo Cruz on 21/02/26.
//

public final class CountryService: Sendable {
    public init() {}
    
    func getCountryInfo(nameCountry: String) async throws -> CountryResponse? {
        return try await NetworkClient.shared.makeRequest(country: nameCountry)
    }
}
