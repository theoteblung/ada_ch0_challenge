//
//  LoginViewModel.swift
//  Trial1
//
//  Created by Christofer Theodore on 07/03/26.
//

import Foundation
import SwiftUI
import Combine

class LoginViewModel: ObservableObject {
    
    @Published var email: String = ""
    @Published var password: String = ""
    @Published var message: String = ""
    
    func login() {
        if email.isEmpty || password.isEmpty {
            message = "Please fill in all fields."
            return
        }
        if email=="test@test.com" && password=="password" {
            message = "Login successful!"
        }else {
            message = "Invalid credentials."
        }
    }
}
