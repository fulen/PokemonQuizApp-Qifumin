//
//  PokemonSpecies.swift
//  PokemonQuizApp
//
//  Created by qifumin on 2026/6/26.
//

import SwiftUI
extension Color {
    static func fromPokeColor(_ name: String?) -> Color {
        switch name?.lowercased() {
        case "black": return .black
        case "blue": return .blue
        case "brown": return .brown
        case "gray": return .gray
        case "green": return .green
        case "pink": return .pink
        case "purple": return .purple
        case "red": return .red
        case "white": return .white
        case "yellow": return .yellow
        default: return .gray.opacity(0.3)
        }
    }
}
//struct SpeciesSearchResult: Identifiable {
//    let id: Int
//    let name: String
//    let captureRate: Int
//    let pokemons: [PokemonItem]
//    let colorName: String?
//}
struct PokemonItem: Identifiable {
    let id: Int
    let name: String
}
//struct PokemonDetail: Identifiable {
//    let id: Int
//    let name: String
//    let abilities: [String]
//}
