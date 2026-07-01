//
//  PokemonQuizAppApp.swift
//  PokemonQuizApp
//
//  Created by qifumin on 2026/6/25.
//

import SwiftUI

@main
struct iOSQuizDemoApp: App {
    @AppStorage("hasSeenWelcome") private var hasSeenWelcome = false
    
    var body: some Scene {
        WindowGroup {
            if !hasSeenWelcome {
                WelcomeView()
            } else {
                SearchView()
            }
        }
    }
}
