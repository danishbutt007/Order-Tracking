//
//  SignUpView.swift
//  Order Tracking
//
//  Created by ibsol_mac on 02/03/2026.
//
import SwiftUI

struct SignUpView: View {
    @Environment(AuthService.self) var authService
    @Binding var showSignUp: Bool
    
    @State private var name = ""
    @State private var email = ""
    @State private var phone = ""
    @State private var password = ""
    @State private var confirmPassword = ""
    
    var passwordsMatch: Bool { password == confirmPassword }
    var formValid: Bool { !name.isEmpty && !email.isEmpty && !password.isEmpty && passwordsMatch }
    
    var body: some View {
        VStack(spacing: 24) {
            Spacer()
            
            VStack(spacing: 8) {
                Text("Create Account")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                Text("Let's get you set up")
                    .foregroundStyle(.secondary)
            }
            
            Spacer()
            
            VStack(spacing: 16) {
                TextField("Full Name", text: $name)
                    .textFieldStyle(.roundedBorder)
                
                TextField("Email", text: $email)
                    .keyboardType(.emailAddress)
                    .autocorrectionDisabled()
                    .textInputAutocapitalization(.never)
                    .textFieldStyle(.roundedBorder)
                
                TextField("Phone (optional)", text: $phone)
                    .keyboardType(.phonePad)
                    .textFieldStyle(.roundedBorder)
                
                SecureField("Password", text: $password)
                    .textFieldStyle(.roundedBorder)
                
                SecureField("Confirm Password", text: $confirmPassword)
                    .textFieldStyle(.roundedBorder)
                
                if !confirmPassword.isEmpty && !passwordsMatch {
                    Text("Passwords don't match")
                        .foregroundStyle(.red)
                        .font(.caption)
                }
                
                if let error = authService.error {
                    Text(error)
                        .foregroundStyle(.red)
                        .font(.caption)
                }
            }
            .padding(.horizontal)
            
            Button {
                Task {
                    await authService.signUp(
                        name: name,
                        email: email,
                        password: password,
                        phone: phone.isEmpty ? nil : phone
                    )
                }
            } label: {
                Group {
                    if authService.isLoading {
                        ProgressView()
                    } else {
                        Text("Create Account")
                    }
                }
                .frame(maxWidth: .infinity)
            }
            .buttonStyle(.borderedProminent)
            .disabled(!formValid || authService.isLoading)
            .padding(.horizontal)
            
            Spacer()
            
            HStack {
                Text("Already have an account?")
                    .foregroundStyle(.secondary)
                Button("Sign In") {
                    showSignUp = false
                }
            }
            .font(.subheadline)
            .padding(.bottom)
        }
    }
}
