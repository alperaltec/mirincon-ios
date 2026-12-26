//
//  LoginAuthDto.swift
//  mirinconios
//
//  Created by Alex Peralta on 25/12/26.
//

import Foundation


struct LoginRequestDto: Encodable {
    let authFlow: String
    let clientId: String
    let authParameters: AuthParameters
    
    enum CodingKeys: String, CodingKey {
        case authFlow = "AuthFlow"
        case clientId = "ClientId"
        case authParameters = "AuthParameters"
    }
    
    struct AuthParameters: Encodable {
        let userName: String
        let password: String
        
        enum CodingKeys: String, CodingKey {
            case userName = "USERNAME"
            case password = "PASSWORD"
        }
    }
}

struct LoginResponseDto: Decodable {
    let authenticationResult: AuthenticationResult
    
    enum CodingKeys: String, CodingKey {
        case authenticationResult = "AuthenticationResult"
    }
    
    struct AuthenticationResult: Decodable {
        let accessToken: String
        let idToken: String
        let refreshToken: String
        let expiresIn: Int
        let tokenType: String
    }
}
