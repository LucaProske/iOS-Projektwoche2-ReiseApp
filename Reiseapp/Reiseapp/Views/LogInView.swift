//
//  LogInView.swift
//  Reiseapp
//
//  Created by Dietmar Otto on 24.03.25.
//

import SwiftUI

struct LogInView: View {
    @StateObject private var viewModel = LoginViewModel()
    @State private var navigateToNavigator = false
    
    var body: some View {
        NavigationStack {
            ZStack {
                GeometryReader { geometry in
                    Image("Wolkenfall")
                        .resizable()
                        .scaledToFill()
                        .aspectRatio(contentMode: .fill)
                        .frame(width: geometry.size.width)
                        .edgesIgnoringSafeArea(.all)
                }
                
                VStack {
                    Spacer()
                    
                    VStack(spacing: 16) {
                        Text("Login")
                            .font(.largeTitle)
                            .foregroundColor(.white)
                            .padding(.bottom, 20)
                        
                        TextField("E-Mail", text: $viewModel.email)
                            .padding()
                            .background(Color.white.opacity(0.8))
                            .cornerRadius(8)
                            .autocapitalization(.none)
                            .keyboardType(.emailAddress)
                        
                        HStack {
                            if viewModel.isPasswordVisible {
                                TextField("Passwort", text: $viewModel.password)
                                    .padding()
                                    .background(Color.white.opacity(0.8))
                                    .cornerRadius(8)
                            } else {
                                SecureField("Passwort", text: $viewModel.password)
                                    .padding()
                                    .background(Color.white.opacity(0.8))
                                    .cornerRadius(8)
                            }
                            Button(action: {
                                viewModel.isPasswordVisible.toggle()
                            }) {
                                Image(systemName: viewModel.isPasswordVisible ? "eye.slash.fill" : "eye.fill")
                                    .foregroundColor(.gray)
                            }
                            .padding(.trailing)
                        }
                        
                        if viewModel.loginFailed {
                            Text("Login fehlgeschlagen. Bitte überprüfen Sie die E-Mail oder das Passwort.")
                                .foregroundColor(.red)
                                .padding(.top, 10)
                        }
                        
                        if viewModel.invalidEmail {
                            Text("Bitte tragen Sie eine gültige E-Mail ein.")
                                .foregroundColor(.red)
                                .padding(.top, 10)
                        }
                        
                        Button(action: {
                            viewModel.login()
                        }) {
                            Text("Login")
                                .foregroundColor(.white)
                                .padding()
                                .frame(maxWidth: .infinity)
                                .background(viewModel.isLoginButtonDisabled ? Color.gray : Color.blue)
                                .cornerRadius(8)
                        }
                        .disabled(viewModel.isLoginButtonDisabled)
                        .padding(.top, 20)
                        
                        Button(action: {
                            print("Registrieren Button geklickt (keine Funktion)")
                        }) {
                            Text("Registrieren")
                                .foregroundColor(.blue)
                                .padding(.top, 10)
                        }
                    }
                    .frame(maxWidth: 600)
                    .padding(.horizontal)
                    .multilineTextAlignment(.center)
                    
                    Spacer()
                }
                .frame(maxWidth: .infinity, alignment: .center)
            }
            .navigationDestination(isPresented: $navigateToNavigator) {
                NavigatorView()
            }
        }
        .onChange(of: viewModel.loginSuccess) { _, newValue in
            if newValue {
                navigateToNavigator = true
            }
        }
    }
}


//var email: String = "testuser@mail.com"
//var password: String = "test123"
#Preview {
    NavigationStack {
        LogInView()
    }
}
