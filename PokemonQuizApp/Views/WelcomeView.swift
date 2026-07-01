//
//  WelcomeView.swift
//  PokemonQuizApp
//
//  Created by qifumin on 2026/6/25.
//

import SwiftUI

struct WelcomeView: View {
    @AppStorage("hasSeenWelcome") private var hasSeenWelcome = false
    
    var body: some View {
        VStack(spacing: 20) {
            Text("Welcome to Pokémon Quiz")
                .font(.largeTitle)
                .fontWeight(.bold)
            Text("Search your favorite Pokémon!")
                .foregroundColor(.secondary)
        }
        .onAppear {
            DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                withAnimation { hasSeenWelcome = true }
            }
        }
    }
}
