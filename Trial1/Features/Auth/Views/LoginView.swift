//
//  LoginView.swift
//  Trial1
//
//  Created by Christofer Theodore on 07/03/26.
//

import SwiftUI

struct LoginView: View {
    @StateObject private var viewModel = LoginViewModel()
    var body: some View {
        VStack(spacing: 20) {
            Text("Login").font(Font.largeTitle)
            TextField("Email", text: $viewModel.email)
                .textFieldStyle(.roundedBorder)
                .textInputAutocapitalization(.never)
                .keyboardType(.emailAddress)
            SecureField("Password", text: $viewModel.password)
            Button("Login") {
                viewModel.login()
            }
            .buttonStyle(.borderedProminent)
            
            Text(viewModel.message).foregroundStyle(.red)
        }
        .padding()
    }
}
#Preview {
    LoginView()
}
