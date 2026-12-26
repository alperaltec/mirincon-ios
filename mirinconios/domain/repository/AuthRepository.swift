//
//  AuthRepository.swift
//  mirinconios
//
//  Created by Alex Peralta on 25/12/26.
//

import Foundation

protocol AuthRepository {
    func login(request: LoginRequestDomain) async throws -> LoginResponseDomain
}
