//
//  mirinconiosApp.swift
//  mirinconios
//
//  Created by Alex Peralta on 24/12/26.
//

import SwiftUI

@main
struct mirinconiosApp: App {
    @State private var router = AppRouter()
    
    
    var body: some Scene {
        WindowGroup {
            Group {
                if router.isAuthenticated {
                    NavigationStack(path: $router.mainPath) {
                        HomeView().navigationDestination(for: MainRoute.self) { route in
                            switch route {
                            case .settings:
                                Text("Detalle de settings")
                            }
                            
                        }
                    }
                } else {
                    NavigationStack(path: $router.authPath) {
                        LoginView().navigationDestination(for: AuthRoute.self) { route in
                            switch route {
                            case .register:
                                Text("Hola")
                            case .forgotPassword: Text("Hola")
                            }
                        }
                    }
                }
            }.environment(router)
        }
    }
}
