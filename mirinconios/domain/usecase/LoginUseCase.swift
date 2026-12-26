//
//  LoginUseCase.swift
//  mirinconios
//
//  Created by Alex Peralta on 25/12/26.
//

import Foundation

final class LoginUseCase {
    private let repository: AuthRepository
    
    
    init(repository: AuthRepository) {
        self.repository = repository
    }
    
    func execute(request: LoginRequestDomain) async throws -> LoginResponseDomain {
        return try await repository.login(request: request)
    }
}
