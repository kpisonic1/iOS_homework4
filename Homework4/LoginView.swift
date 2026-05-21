//
//  LoginView.swift
//  Homework4
//
//  Created by Karla Pisonic on 20.05.2026..
//

import SwiftUI

struct LoginView: View {
    @Environment(AuthService.self) private var authService
    
    @State private var username: String = ""
    @State private var password: String = ""
    @State private var alert: Bool = false
    @State private var isLoading: Bool = false
    @State private var errMessage: String = ""
    
    var body: some View {
        ZStack {
            VStack {
                Spacer()
                
                // Card
                VStack(spacing: 24) {
                    Text("Log into the app")
                        .font(.title2)
                        .fontWeight(.semibold)
                        //.fontDesign(.monospaced)
                    
                    VStack(spacing: 12) {
                        TextField("Username", text: $username)
                            .textFieldStyle(.roundedBorder)
                            .autocorrectionDisabled()
                            .textInputAutocapitalization(.never)
                        
                        SecureField("Password", text: $password)
                            .textFieldStyle(.roundedBorder)
                    }
                    
                    Button {
                        Task { await login() }
                    } label: {
                        Text(isLoading ? "Loading..." : "Login")
                            .frame(maxWidth: .infinity)
                    }
                    .disabled(username.isEmpty || password.isEmpty || isLoading)
                    .buttonStyle(.bordered)
                }
                .padding(24)
                .background(
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(Color.black.opacity(0.2), lineWidth: 1)
                    
                )
                .padding(.horizontal, 32)
                
                Spacer()
            }
        }
        .alert("Error happened", isPresented: $alert) {
            Button("OK") {}
        } message: {
            Text(errMessage)
        }
    }
    
    private func login() async {
        isLoading = true
        do {
            try await authService.login(username: username, password: password)
        } catch {
            errMessage = error.localizedDescription
            alert = true
        }
        isLoading = false
    }
}
