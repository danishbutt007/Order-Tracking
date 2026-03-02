//
//  SignInView.swift
//  Order Tracking
//
//  Created by ibsol_mac on 02/03/2026.
//
import SwiftUI

struct SignInView: View {
    @Environment(AuthService.self) var authService
    @Binding var showSignUp: Bool
    
    @State private var email = ""
    @State private var password = ""
    @State private var showPassword = false
    
    var body: some View {
        VStack(spacing: 24) {
            Spacer()
            
            // Header
            VStack(spacing: 8) {
                Text("Welcome Back")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                Text("Sign in to continue")
                    .foregroundStyle(.secondary)
            }
            
            Spacer()
            
            // Fields
            VStack(spacing: 16) {
                TextField("Email", text: $email)
                    .keyboardType(.emailAddress)
                    .autocorrectionDisabled()
                    .textInputAutocapitalization(.never)
                    .textFieldStyle(.roundedBorder)
                
                HStack {
                    Group {
                        if showPassword {
                            TextField("Password", text: $password)
                        } else {
                            SecureField("Password", text: $password)
                        }
                    }
                    .autocorrectionDisabled()
                    .textInputAutocapitalization(.never)
                    
                    Button {
                        showPassword.toggle()
                    } label: {
                        Image(systemName: showPassword ? "eye.slash" : "eye")
                            .foregroundStyle(.secondary)
                    }
                }
                .textFieldStyle(.roundedBorder) // won't work on HStack — see note below
                .padding(.horizontal, 8)
                .overlay(RoundedRectangle(cornerRadius: 6).stroke(Color(.systemGray4)))
                
                if let error = authService.error {
                    Text(error)
                        .foregroundStyle(.red)
                        .font(.caption)
                }
            }
            .padding(.horizontal)
            
            // Actions
            VStack(spacing: 12) {
                Button {
                    Task { await authService.signIn(email: email, password: password) }
                } label: {
                    Group {
                        if authService.isLoading {
                            ProgressView()
                        } else {
                            Text("Sign In")
                        }
                    }
                    .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
                .disabled(authService.isLoading || email.isEmpty || password.isEmpty)
                .padding(.horizontal)
                
                Button("Continue as Guest") {
                    authService.continueAsGuest()
                }
                .foregroundStyle(.secondary)
            }
            
            Spacer()
            
            // Switch to Sign Up
            HStack {
                Text("Don't have an account?")
                    .foregroundStyle(.secondary)
                Button("Sign Up") {
                    showSignUp = true
                }
            }
            .font(.subheadline)
            .padding(.bottom)
        }
        .onAppear {
            if authService.authState == .guest {
                authService.continueAsGuest()
            }
        }
    }
}
