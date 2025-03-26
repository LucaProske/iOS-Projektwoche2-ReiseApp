//
//  LogInViewModel.swift
//  Reiseapp
//
//  Created by Dietmar Otto on 24.03.25.
//

import Foundation
import SwiftUI

class LoginViewModel: ObservableObject {
    @Published var email = ""
    @Published var password = ""
    @Published var isPasswordVisible = false
    @Published var loginFailed = false
    @Published var invalidEmail = false
    @Published var loginSuccess = false
    @AppStorage("stayLoggedIn") var stayLoggedIn = false
    
    let testUser = User()
    
    var isLoginButtonDisabled: Bool {
        email.isEmpty || password.isEmpty
    }
    
    func login() {
        if !isValidEmail(email) {
            invalidEmail = true
            loginFailed = false
            return
        } else {
            invalidEmail = false
        }
        
        if email == testUser.email && password == testUser.password {
            loginFailed = false
            loginSuccess = true
            if stayLoggedIn {
                UserDefaults.standard.set(true, forKey: "isUserLoggedIn")
            }
        } else {
            loginFailed = true
            loginSuccess = false
        }
    }
    
    func isValidEmail(_ email: String) -> Bool {
        let emailRegex = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,64}"
        let emailPredicate = NSPredicate(format:"SELF MATCHES %@", emailRegex)
        return emailPredicate.evaluate(with: email)
    }
}
