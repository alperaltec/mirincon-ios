//
//  AppRouter.swift
//  mirinconios
//
//  Created by Alex Peralta on 25/12/26.
//

import Foundation
import SwiftUI

@Observable
final class AppRouter {
    var isAuthenticated: Bool = false
    var authPath = NavigationPath()
    var mainPath = NavigationPath()
    
    func loginSuccess() {
        authPath = NavigationPath()
        isAuthenticated = true
    }
    
    func logout() {
        mainPath = NavigationPath()
        isAuthenticated = false
    }
}
