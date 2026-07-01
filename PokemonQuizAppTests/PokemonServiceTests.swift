//
//  PokemonServiceTests.swift
//  PokemonQuizAppTests
//
//  Created by qifumin on 2026/6/30.
//

import XCTest
@testable import PokemonQuizApp

final class PokemonServiceTests: XCTestCase {

    //  验证搜索功能是否返回正确数据
    func testSearchSpeciesReturnsData() async throws {
        let service = MockSearchSuccessService()
        
        let results = try await service.searchSpecies(name: "bulba", limit: 10, offset: 0)
        
        XCTAssertEqual(results.count, 1)
        XCTAssertEqual(results.first?.name, "bulbasaur")
        XCTAssertEqual(results.first?.colorName, "green")
    }

    //  验证详情获取功能
    func testGetPokemonDetailReturnsData() async throws {
        let service = MockSearchSuccessService()
        
        let detail = try await service.getPokemonDetail(name: "bulbasaur")
        
        XCTAssertEqual(detail.name, "bulbasaur")
        XCTAssertTrue(detail.abilities.contains("overgrow"))
    }

    // 验证错误处理
    func testSearchSpeciesThrowsErrorOnNetworkFailure() async {
        let service = MockNetworkErrorService()
        
        do {
            _ = try await service.searchSpecies(name: "pikachu", limit: 10, offset: 0)
            XCTFail("Expected an error to be thrown, but it succeeded.")
        } catch {
            XCTAssertTrue(error is URLError)
        }
    }
}
