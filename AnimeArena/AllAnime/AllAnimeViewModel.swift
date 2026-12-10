//
//  AllAnimeViewModel.swift
//  AnimeArena
//
//  Created by Vikas Vaish on 25/10/26.
//

import Foundation
import Combine


@Observable
@MainActor
class AllAnimeViewModel {
    private let repository: AnimeRepositoryProtocol
    var animeMetaData: Meta?
    var topAnime: [AnimeDetail] = []
    var upcomingAnime: [AnimeDetail] = []
    var currentAnime: [AnimeDetail] = []
    var searchAnime: [AnimeDetail] = []
    var isTopAnimeLoading = false
    var isUpcomingAnimeLoading = false
    var isCurrentAnimeLoading = false
    var isSearchAnimeLoading = false
    var hasMorePages = true
    var errorMessage: String?
    private var currentPage = 1
    
    init(repository: AnimeRepositoryProtocol) {
        self.repository = repository
    }
    
    func fetchAllAnime() async {
        guard !isTopAnimeLoading, hasMorePages else { return }
        isTopAnimeLoading = true
        defer {
            isTopAnimeLoading = false
        }
        do {
            let newAnime = try await repository.fetchTopAnime(page: currentPage)
            guard let currentPageAnime = newAnime.data, !currentPageAnime.isEmpty else {
                hasMorePages = false
                return
            }
            topAnime.append(contentsOf: currentPageAnime)
            hasMorePages = newAnime.meta?.pagination?.hasNextPage ?? false
            currentPage += 1
            errorMessage = nil
        } catch let error as NetworkError {
            switch error {
            case .tooManyRequests(let retryAfter):
                errorMessage = retryAfter.map {
                    "Too many request. Try again in \(Int($0)) seconds"
                } ?? "Too many request.Please try again later."
            default:
                errorMessage = "Something went wrong."
            }
        } catch {
            errorMessage = error.localizedDescription
        }
    }
    
    func fetchUpcomingAnime() async {
        guard !isUpcomingAnimeLoading else { return }
        isUpcomingAnimeLoading = true
        defer {
            isUpcomingAnimeLoading = false
        }
        do {
            let upcomingAnimeData = try await repository.fetchUpcomingAnime()
            guard let upcomingData = upcomingAnimeData.data, !upcomingData.isEmpty else {
                return
            }
            upcomingAnime.append(contentsOf: upcomingData)
            errorMessage = nil
        } catch let error as NetworkError {
            switch error {
            case .tooManyRequests(let retryAfter):
                errorMessage = retryAfter.map {
                    "Too many request. Try again in \(Int($0)) seconds"
                } ?? "Too many request"
            default:
                errorMessage = "Something went wrong"
            }
        } catch {
            errorMessage = error.localizedDescription
        }
    }
    
    func fetchCurrentAnime() async {
        guard !isCurrentAnimeLoading else { return }
        isCurrentAnimeLoading = true
        defer {
            isCurrentAnimeLoading = false
        }
        do {
            let currentAnimeData = try await repository.fetchCurrentAnime()
            guard let currentData = currentAnimeData.data, !currentData.isEmpty else {
                return
            }
            currentAnime.append(contentsOf: currentData)
            errorMessage = nil
        } catch let error as NetworkError {
            switch error {
            case .tooManyRequests(let retryAfter):
                errorMessage = retryAfter.map {
                    "Too many request. Try again in \(Int($0)) seconds"
                } ?? "Too many request"
            default:
                errorMessage = "Something went wrong"
            }
        } catch {
            errorMessage = error.localizedDescription
        }
    }
    
    
    func fetchSearchAnime(searchText: String) async {
        let query = searchText.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !query.isEmpty else {
            searchAnime = []
            return
        }
        isSearchAnimeLoading = true
        defer {
            isSearchAnimeLoading = false
        }
        do {
            let searchAnimeData = try await repository.fetchSearchAnime(searchText: query)
            searchAnime = searchAnimeData.data ?? []
            errorMessage = nil
        } catch let error as NetworkError {
            switch error as NetworkError {
            case .tooManyRequests(let retryAfter):
                errorMessage = retryAfter.map{
                    "Too many request. Try again in \(Int($0)) seconds"
                } ?? "Too many request"
            default:
                errorMessage = error.localizedDescription
            }
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}
