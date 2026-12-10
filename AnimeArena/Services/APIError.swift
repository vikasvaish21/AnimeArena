//
//  APIError.swift
//  AnimeArena
//
//  Created by Vikas Vaish on 26/10/26.
//

import Foundation

enum NetworkError: LocalizedError {
    case invalidURL
    case InvalidResponse
    case statusCode(Int)
    case networkError(URLError)
    case decodingError(Error)
    case unknown(Error)
    case tooManyRequests(retryAfter: TimeInterval?)
    
    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "Invalid URL"
        case .InvalidResponse:
            return "invalid server response"
        case .statusCode(let code):
            return "Server returned status Code: \(code)"
        case .decodingError(let error):
            return "failed to decode response"
        case .unknown(let error):
            return error.localizedDescription
        case .networkError(let error):
            return error.localizedDescription
        case .tooManyRequests(let retryAfter):
            if let retryAfter {
                return "Too many requests. Try again later in \(Int(retryAfter)) seconds."
            } else {
                return "Too many requests. please try again later."
            }
        }
    }
}
