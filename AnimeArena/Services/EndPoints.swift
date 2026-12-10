//
//  Endpoints.swift
//  AnimeArena
//
//  Created by Vikas Vaish on 25/10/26.
//

import Foundation

enum EndPoints {
    case topAnime(page: Int)
    case upcomingAnime
    case currentAnime
    case searchAnime(searchText: String)
    private var baseUrl: URL {
        URL(string: "https://jikan.lucashdo.com/v1")!
    }
    
    private var path: String {
        switch self {
        case .topAnime:
            return "/top/anime"
        case .upcomingAnime:
            return "/seasons/upcoming"
        case .currentAnime:
            return "/seasons/now"
        case .searchAnime:
            return "/anime"
        }
    }
    
    private var queryItem: [URLQueryItem]? {
        switch self {
        case .topAnime(let page):
            return [
                URLQueryItem(name: "page", value: String(page))
            ]
            
        case .upcomingAnime:
            return nil
        case .currentAnime:
            return nil
        case .searchAnime(let searchText):
            return [URLQueryItem(name: "q", value: searchText)]
        }
    }
    
    var url: URL {
        var component = URLComponents(url: baseUrl.appendingPathComponent(path),  resolvingAgainstBaseURL: false)
        component?.queryItems = queryItem
        return (component?.url)!
    }
}
