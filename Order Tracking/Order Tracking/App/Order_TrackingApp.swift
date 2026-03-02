//
//  Order_TrackingApp.swift
//  Order Tracking
//
//  Created by ibsol_mac on 02/03/2026.
//

import SwiftUI
import FirebaseCore

@main
struct Order_TrackingApp: App {
    @UIApplicationDelegateAdaptor(AppDelegate.self) var delegate
    @State private var authService = AuthService()
    
    init() {
    }

    var body: some Scene {
        WindowGroup {
            RootView()
                .environment(authService)
                .task {
                    authService.listenToAuthState()
                }
        }
    }
}
