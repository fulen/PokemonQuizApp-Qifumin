//
//  PokemonServiceProtocol.swift
//  PokemonQuizApp
//
//  Created by qifumin on 2026/6/30.
//

import Foundation

struct SpeciesSearchResult: Identifiable {
    let id: Int
    let name: String
    let captureRate: Int
    let pokemons: [PokemonItem]
    let colorName: String?
}

struct PokemonDetail {
    let id: Int
    let name: String
    let abilities: [String]
}

protocol PokemonServiceProtocol {
    func searchSpecies(name: String, limit: Int, offset: Int) async throws -> [SpeciesSearchResult]
    func getPokemonDetail(name: String) async throws -> PokemonDetail
}
