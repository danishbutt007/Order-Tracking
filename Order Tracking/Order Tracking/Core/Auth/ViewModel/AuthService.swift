//
//  AuthService.swift
//  Order Tracking
//
//  Created by ibsol_mac on 02/03/2026.
//

import FirebaseAuth
import Observation
import Firebase
import FirebaseFirestore

enum AuthState: Equatable {
    case unauthenticated
    case authenticated(User)
    case guest
}

@Observable
class AuthService {
    var authState: AuthState = .guest
    var isLoading: Bool = false
    var error: String? = nil
    
    private var authStateHandle: AuthStateDidChangeListenerHandle?
    
    init() { }
    
    func listenToAuthState() {
        authStateHandle = Auth.auth().addStateDidChangeListener { [weak self] _, firebaseUser in
            guard let self else { return }
            if let firebaseUser {
                // Fetch full user profile from Firestore
                Task { await self.fetchUser(uid: firebaseUser.uid) }
            } else {
                self.authState = .guest
            }
        }
    }
    
    func signIn(email: String, password: String) async {
        isLoading = true
        error = nil
        do {
            let result = try await Auth.auth().signIn(withEmail: email, password: password)
            await fetchUser(uid: result.user.uid)
        } catch {
            self.error = error.localizedDescription
        }
        isLoading = false
    }
    
    func signUp(name: String, email: String, password: String, phone: String?) async {
        isLoading = true
        error = nil
        do {
            let result = try await Auth.auth().createUser(withEmail: email, password: password)
            let user = User(id: result.user.uid, name: name, email: email, phone: phone, savedAddresses: [])
            try await saveUserToFirestore(user)
            authState = .authenticated(user)
        } catch {
            self.error = error.localizedDescription
        }
        isLoading = false
    }
    
    func continueAsGuest() {
        authState = .guest
    }
    
    func signOut() {
        try? Auth.auth().signOut()
        authState = .unauthenticated
    }
    
    private func fetchUser(uid: String) async {
        do {
            let user = try await Firestore.firestore().collection("users").document(uid).getDocument(as: User.self)
            authState = .authenticated(user)
        } catch {
            self.error = error.localizedDescription
        }
    }
    
    private func saveUserToFirestore(_ user: User) async throws {
        try Firestore.firestore().collection("users").document(user.id).setData(from: user)
    }
    
    deinit {
        if let handle = authStateHandle {
            Auth.auth().removeStateDidChangeListener(handle)
        }
    }
}
