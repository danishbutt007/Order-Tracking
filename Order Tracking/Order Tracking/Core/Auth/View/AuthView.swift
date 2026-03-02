//
//  AuthView.swift
//  Order Tracking
//
//  Created by ibsol_mac on 02/03/2026.
//


import SwiftUI

struct AuthView: View {
    @State private var showSignUp = false
    
    var body: some View {
        NavigationStack {
            if showSignUp {
                SignUpView(showSignUp: $showSignUp)
            } else {
                SignInView(showSignUp: $showSignUp)
            }
        }
    }
}