//
//  LoginAuthEntity.swift
//  mirinconios
//
//  Created by Alex Peralta on 25/12/26.
//

import Foundation


struct LoginRequestDomain {
    let username: String
    let password: String
}

struct LoginResponseDomain {
    let accessToken: String
    let idToken: String
    let refreshToken: String
    let expiresIn: Int
    let tokenType: String
}

