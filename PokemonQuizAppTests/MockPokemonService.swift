//
//  PokemonServiceTests.swift
//  PokemonQuizAppTests
//
//  Created by qifumin on 2026/6/30.
//

import Foundation
@testable import PokemonQuizApp

// 模拟成功的搜索数据
class MockSearchSuccessService: PokemonServiceProtocol {
    func searchSpecies(name: String, limit: Int, offset: Int) async throws -> [SpeciesSearchResult] {
        return [
            SpeciesSearchResult(
                id: 1,
                name: "bulbasaur",
                captureRate: 45,
                pokemons: [],
                colorName: "green"
            )
        ]
    }
    
    func getPokemonDetail(name: String) async throws -> PokemonDetail {
        return PokemonDetail(id: 1, name: "bulbasaur", abilities: ["overgrow"])
    }
}

// 模拟网络错误的服务
class MockNetworkErrorService: PokemonServiceProtocol {
    func searchSpecies(name: String, limit: Int, offset: Int) async throws -> [SpeciesSearchResult] {
        throw URLError(.notConnectedToInternet)
    }
    
    func getPokemonDetail(name: String) async throws -> PokemonDetail {
        throw URLError(.notConnectedToInternet)
    }
}
