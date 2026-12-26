//
//  AuthRepositoryImpl.swift
//  mirinconios
//
//  Created by Alex Peralta on 25/12/26.
//

import Foundation


final class AuthRepositoryImpl: AuthRepository {
    private let apiClient: APIClient
    private let clientId: String
    
    init(apiClient: APIClient, clientId: String) {
        self.apiClient = apiClient
        self.clientId = clientId
    }
    
    func login(request: LoginRequestDomain) async throws -> LoginResponseDomain {
        let dto = request.toData(clientId: clientId)
        let responseDto: LoginResponseDto = try await apiClient.request(endpoint: .login, body: dto)
        return responseDto.toDomain()
    }
}
