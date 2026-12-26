//
//  AuthMapper.swift
//  mirinconios
//
//  Created by Alex Peralta on 25/12/26.
//

import Foundation


extension LoginRequestDomain {
    func toData(clientId: String) -> LoginRequestDto {
        LoginRequestDto(
            authFlow: "USER_PASSWORD_AUTH",
            clientId: clientId,
            authParameters: .init(
                userName: username,
                password: password
            )
        )
    }
}


extension LoginResponseDto {
    func toDomain() -> LoginResponseDomain {
        LoginResponseDomain(
            accessToken: authenticationResult.accessToken,
            idToken: authenticationResult.idToken,
            refreshToken: authenticationResult.refreshToken,
            expiresIn: authenticationResult.expiresIn,
            tokenType: authenticationResult.tokenType
        )
    }
}
