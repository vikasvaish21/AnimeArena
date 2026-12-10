//
//  AnimeRepository.swift
//  AnimeArena
//
//  Created by Vikas Vaish on 25/10/26.
//

import Foundation

protocol AnimeRepositoryProtocol {
    func fetchTopAnime(page: Int) async throws -> AllAnime
    func fetchUpcomingAnime() async throws -> AllAnime
    func fetchCurrentAnime() async throws -> AllAnime
    func fetchSearchAnime(searchText: String) async throws -> AllAnime 
}

class AnimeRepository : AnimeRepositoryProtocol {
    private let apiService : APIClientProtocol
    var allAnime: AllAnime? = nil
    
    init(apiService: APIClientProtocol) {
        self.apiService = apiService
    }
    
    func fetchTopAnime(page: Int) async throws -> AllAnime {
        let response = try await apiService.request(endPoint: .topAnime(page: page), expected: AllAnime.self)
        return response
    }
    
    func fetchUpcomingAnime() async throws -> AllAnime {
        let response = try await apiService.request(endPoint: .upcomingAnime, expected: AllAnime.self)
        return response
    }
    
    func fetchCurrentAnime() async throws -> AllAnime {
        let response = try await apiService.request(endPoint: .currentAnime, expected: AllAnime.self)
        return response
    }
    
    func fetchSearchAnime(searchText: String) async throws -> AllAnime {
        let response = try await apiService.request(endPoint: .searchAnime(searchText: searchText), expected: AllAnime.self)
        return response
    }
}
