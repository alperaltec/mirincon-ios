//
//  NetworkError.swift
//  mirinconios
//
//  Created by Alex Peralta on 25/12/26.
//

import Foundation


enum NetworkError: Error {
    case invalidURL
    case invalidResponse
    case clientError(statusCode: Int)
    case serverError(statusCode: Int)
    case unexpectedStatusCode(Int)
    case transportError(Error)
}


extension NetworkError: LocalizedError {
    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "La dirección del servicio no es válida."
        case .invalidResponse:
            return "No se recibió una respuesta HTTP válida."
        case .clientError(let code):
            return "Error de solicitud (código \(code))."
        case .serverError(let code):
            return "Error interno del servidor (código \(code))."
        case .unexpectedStatusCode(let code):
            return "Código de estado inesperado: \(code)."
        case .transportError(let error):
            return "Fallo de conexión: \(error.localizedDescription)"
        }
    }
}
