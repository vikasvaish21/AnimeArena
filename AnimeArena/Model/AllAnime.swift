//
//  AllAnime.swift
//  AnimeArena
//
//  Created by Vikas Vaish on 26/10/26.

import Foundation

// MARK: - AllAnime
nonisolated
struct AllAnime: Codable {
    let data: [AnimeDetail]?
    let meta: Meta?

    enum CodingKeys: String, CodingKey {
        case data = "data"
        case meta = "meta"
    }
}

// MARK: - AnimeDetail
struct AnimeDetail: Codable, Identifiable, Equatable {
    let id: Int
    let title: String?
    let imageURL: String?
    let score: Double?
    let type: TypeEnum?
    let episodes: Int?
    let startDate: String?
    let members: Int?

    enum CodingKeys: String, CodingKey {
        case id = "malId"
        case title = "title"
        case imageURL = "imageUrl"
        case score = "score"
        case type = "type"
        case episodes = "episodes"
        case startDate = "startDate"
        case members = "members"
    }
}

enum TypeEnum: String, Codable {
    case movie = "Movie"
    case ona = "ONA"
    case ova = "OVA"
    case tv = "TV"
    case cm = "CM"
    case music = "Music"
    case special = "Special"
    case unknown = "Unknown"
    case tvSpecial = "TV Special"
}

// MARK: - Meta
struct Meta: Codable {
    let cached: Bool?
    let stale: Bool?
    let refreshFailed: Bool?
    let fetchedAt: String?
    let pagination: Pagination?

    enum CodingKeys: String, CodingKey {
        case cached = "cached"
        case stale = "stale"
        case refreshFailed = "refreshFailed"
        case fetchedAt = "fetchedAt"
        case pagination = "pagination"
    }
}

// MARK: - Pagination
struct Pagination: Codable {
    let page: Int?
    let limit: Int?
    let count: Int?
    let hasNextPage: Bool?

    enum CodingKeys: String, CodingKey {
        case page = "page"
        case limit = "limit"
        case count = "count"
        case hasNextPage = "hasNextPage"
    }
}
