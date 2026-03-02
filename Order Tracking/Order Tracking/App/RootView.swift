//
//  RootView.swift
//  Order Tracking
//
//  Created by ibsol_mac on 02/03/2026.
//
import SwiftUI

struct RootView: View {
    @Environment(AuthService.self) var authService
    
    var body: some View {
        switch authService.authState {
        case .unauthenticated:
            AuthView()
        case .authenticated, .guest:
            FulfillmentSelectionView()
        }
    }
}
