//
//  APIClient.swift
//  AnimeArena
//
//  Created by Vikas Vaish on 25/10/26.
//


import Foundation

protocol APIClientProtocol: Sendable {
    func request<T: Sendable & Codable>(endPoint: EndPoints, expected: T.Type) async throws -> T
}

class APIClient: APIClientProtocol, Sendable {
    private let session: URLSession
    
    init(session: URLSession = .shared) {
        self.session = session
    }
    
    private func makeDecoder() -> JSONDecoder {
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        return decoder
    }
    
    func request<T: Sendable & Codable>(endPoint: EndPoints, expected: T.Type) async throws -> T {
        let url = endPoint.url
        var request = URLRequest(url: url)
        request.timeoutInterval = 30
        request.cachePolicy = .reloadIgnoringLocalCacheData
        request.setValue("application/json", forHTTPHeaderField: "Accept")
        curlString(from: request)
        let data: Data
        let response: URLResponse
        do {
            (data, response) = try await session.data(for: request)
        } catch let error as URLError {
            throw NetworkError.networkError(error)
        } catch {
            throw NetworkError.unknown(error)
        }
        
        guard let httpUrlResponse = response as? HTTPURLResponse else {
            throw NetworkError.InvalidResponse
        }
        
        // Handle rate limiting
        if httpUrlResponse.statusCode == 429 {
            let retryAfter = httpUrlResponse.value(
                forHTTPHeaderField: "Retry-After"
            )
            
            print(
                "Rate limited. Retry-After: \(retryAfter ?? "not provided")"
            )
            
            throw NetworkError.tooManyRequests(
                retryAfter: retryAfter.flatMap {
                    TimeInterval($0)
                }
            )
        }
       
        guard 200..<300 ~= httpUrlResponse.statusCode else {
            throw NetworkError.statusCode(httpUrlResponse.statusCode)
        }
        print(curlString(from: request))
        do {
            let decoded = try makeDecoder().decode(expected.self, from: data)
            print("✅ JSON Decoding Successful")
            return decoded
        } catch {
            print("❌ JSON Decoding Failed:", error)
            throw NetworkError.decodingError(error)
        }
    }
    
    func curlString(from request: URLRequest) -> String {
        var components = ["curl -v"]

        if let method = request.httpMethod {
            components.append("-X \(method)")
        }

        if let url = request.url {
            components.append("'\(url.absoluteString)'")
        }

        for (key, value) in request.allHTTPHeaderFields ?? [:] {
            components.append("-H '\(key): \(value)'")
        }

        return components.joined(separator: " \\\n  ")
    }
}
