//
//  PokemonService.swift
//  PokemonQuizApp
//
//  Created by qifumin on 2026/6/25.
//

import Foundation

class PokemonService: PokemonServiceProtocol {
    static let shared = PokemonService()
    
    private let baseUrl = URL(string: "https://beta.pokeapi.co/graphql/v1beta")!
    
    /// 模糊搜索与分页
    func searchSpecies(name: String, limit: Int = 20, offset: Int = 0) async throws -> [SpeciesSearchResult] {
        let query = """
        query SearchSpecies($name: String!, $limit: Int!, $offset: Int!) {
          pokemon_v2_pokemonspecies(
            where: {name: {_ilike: $name}}
            limit: $limit
            offset: $offset
            order_by: {id: asc}
          ) {
            id
            name
            capture_rate
            pokemon_v2_pokemoncolor {
              name
            }
            pokemon_v2_pokemons {
              id
              name
            }
          }
        }
        """
        
        let variables: [String: Any] = [
            "name": "%\(name)%",
            "limit": limit,
            "offset": offset
        ]
        
        // 执行网络请求
        let json = try await executeGraphQL(query: query, variables: variables)
        
        guard let dataDict = json["data"] as? [String: Any],
              let speciesArray = dataDict["pokemon_v2_pokemonspecies"] as? [[String: Any]] else {
            return []
        }
        
        // 类型安全的映射
        return speciesArray.compactMap { dict in
            let pokemons = (dict["pokemon_v2_pokemons"] as? [[String: Any]])?.map {
                PokemonItem(id: $0["id"] as? Int ?? 0, name: $0["name"] as? String ?? "")
            } ?? []
            
            let colorName = (dict["pokemon_v2_pokemoncolor"] as? [String: Any])?["name"] as? String
            
            return SpeciesSearchResult(
                id: dict["id"] as? Int ?? 0,
                name: dict["name"] as? String ?? "",
                captureRate: dict["capture_rate"] as? Int ?? 0,
                pokemons: pokemons,
                colorName: colorName
            )
        }
    }
    
    /// 获取详情
    func getPokemonDetail(name: String) async throws -> PokemonDetail {
        let query = """
        query GetPokemonDetail($name: String!) {
          pokemon_v2_pokemon(where: {name: {_eq: $name}}) {
            id
            name
            pokemon_v2_pokemonabilities {
              pokemon_v2_ability {
                name
              }
            }
          }
        }
        """
        
        let variables = ["name": name.lowercased()]
        let json = try await executeGraphQL(query: query, variables: variables)
        
        guard let dataDict = json["data"] as? [String: Any],
              let pokemons = dataDict["pokemon_v2_pokemon"] as? [[String: Any]],
              let pokemon = pokemons.first else {
            throw NSError(domain: "PokemonService", code: 404, userInfo: [NSLocalizedDescriptionKey: "Pokemon not found"])
        }
        
        let abilities = (pokemon["pokemon_v2_pokemonabilities"] as? [[String: Any]])?.compactMap {
            ($0["pokemon_v2_ability"] as? [String: Any])?["name"] as? String
        } ?? []
        
        return PokemonDetail(
            id: pokemon["id"] as? Int ?? 0,
            name: pokemon["name"] as? String ?? "",
            abilities: abilities
        )
    }
    
    // MARK: - Private Helpe
    private func executeGraphQL(query: String, variables: [String: Any]) async throws -> [String: Any] {
        var request = URLRequest(url: baseUrl)
        request.httpMethod = "POST"
        
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.setValue("application/json", forHTTPHeaderField: "Accept")
        
        let body = ["query": query, "variables": variables] as [String : Any]
        request.httpBody = try JSONSerialization.data(withJSONObject: body)
        
        let (data, response) = try await URLSession.shared.data(for: request)
        
        // 状态码检查
        if let httpResponse = response as? HTTPURLResponse, !(200...299).contains(httpResponse.statusCode) {
            throw NSError(domain: "PokemonService", code: httpResponse.statusCode, userInfo: [NSLocalizedDescriptionKey: "Server Error"])
        }
        
        guard let json = try JSONSerialization.jsonObject(with: data) as? [String: Any] else {
            throw NSError(domain: "PokemonService", code: -1, userInfo: [NSLocalizedDescriptionKey: "Invalid JSON Response"])
        }
        
        return json
    }
}
