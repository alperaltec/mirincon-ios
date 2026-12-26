//
//  ApiEndpoint.swift
//  mirinconios
//
//  Created by Alex Peralta on 25/12/26.
//

import Foundation



enum APIHttpMethod: String {
    case get = "GET"
    case post = "POST"
    case delete = "DELETE"
    case put = "PUT"
}

enum APIEndpoint: String {
    case login
    
    
    var path: String {
        switch self {
        case .login:
            return "api/login"
        }
    }
    
    var method: APIHttpMethod {
        switch self {
        case .login:
            return .get
        }
    }
    
    var headers: [String: String] {
        
        switch self {
        case .login:
            return [
                "Accept": "application/json",
                "Content-Type": "application/json"

            ]
        }
        
    }
}


