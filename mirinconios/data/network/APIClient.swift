//
//  APIClient.swift
//  mirinconios
//
//  Created by Alex Peralta on 25/12/26.
//

import Foundation


final class APIClient {
    private let session: URLSession
    
    init(session: URLSession = APIClient.makeDefaultSession()) {
        self.session = session
    }
    
    private static func makeDefaultSession() -> URLSession {
        let config = URLSessionConfiguration.default
        
        config.timeoutIntervalForRequest = 15
        config.timeoutIntervalForResource = 60
        config.waitsForConnectivity = true
        return URLSession(configuration: config)
    }
    
    func request<Body: Encodable, Response: Decodable>(
        endpoint: APIEndpoint,
        body: Body
    ) async throws -> Response {
        guard let url = URL(string: endpoint.path) else {
            throw NetworkError.invalidURL
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = endpoint.method.rawValue
        endpoint.headers.forEach { key, value in
            request.setValue(value, forHTTPHeaderField: key)
        }
        
        request.httpBody = try JSONEncoder().encode(body)
        
        let data: Data
        let response: URLResponse
        
        do {
            (data, response) = try await session.data(for: request)
        } catch {
            throw NetworkError.transportError(error)
        }
        
        guard let httpResponse = response as? HTTPURLResponse else {
            throw NetworkError.invalidResponse
        }
        
        switch httpResponse.statusCode {
        case 200...299:
            break
        case 400...499:
            throw NetworkError.clientError(statusCode: httpResponse.statusCode)
        case 500...599:
            throw NetworkError.serverError(statusCode: httpResponse.statusCode)
        default:
            throw NetworkError.unexpectedStatusCode(httpResponse.statusCode)
        }
        
        return try JSONDecoder().decode(Response.self, from: data)
    }
}
