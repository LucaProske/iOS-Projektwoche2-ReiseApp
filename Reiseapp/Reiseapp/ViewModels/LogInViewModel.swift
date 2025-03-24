//
//  LogInViewModel.swift
//  Reiseapp
//
//  Created by Dietmar Otto on 24.03.25.
//

import Foundation

class LoginViewModel: ObservableObject {
    @Published var email = ""
        @Published var password = ""
        @Published var isPasswordVisible = false
        @Published var loginFailed = false
        @Published var invalidEmail = false
    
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
            NavigatorView()
        } else {
            loginFailed = true
        }
    }
    
    
    func isValidEmail(_ email: String) -> Bool {
        let emailRegex = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}"
        return email.range(of: emailRegex, options: .regularExpression, range: nil, locale: nil) != nil
    }
}
