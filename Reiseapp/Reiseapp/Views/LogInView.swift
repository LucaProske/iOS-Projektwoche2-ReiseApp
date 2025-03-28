//
//  LogInView.swift
//  Reiseapp
//
//  Created by Dietmar Otto on 24.03.25.
//

import SwiftUI

struct LogInView: View {
    @EnvironmentObject private var viewModel: LoginViewModel
    @State private var planeOffset: CGFloat = -200
    
    var body: some View {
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
                    Image(systemName: "airplane")
                                            .font(.title)
                                            .foregroundColor(.white)
                                            .offset(x: planeOffset)
                                            .onAppear {
                                                withAnimation(.linear(duration: 3).repeatForever(autoreverses: false)) {
                                                    planeOffset = UIScreen.main.bounds.width + 200 // Endposition rechts außerhalb des Bildschirms
                                                }
                                            }

                                        Spacer()
                                            .frame(height: 34)
                    TextField("E-Mail", text: $viewModel.email)
                        .padding()
                        .background(Color.white.opacity(0.8))
                        .cornerRadius(8)
                        .autocapitalization(.none)
                        .keyboardType(.emailAddress)
                    
                    ZStack{
                        HStack {
                            if viewModel.isPasswordVisible {
                                TextField("Passwort", text: $viewModel.password)
                                    .padding()
                                
                            } else {
                                SecureField("Passwort", text: $viewModel.password)
                                    .padding()
                                
                            }
                        }
                            HStack{
                                Spacer()
                                Button(action: {
                                    viewModel.isPasswordVisible.toggle()
                                }) {
                                    Image(systemName: viewModel.isPasswordVisible ? "eye.slash.fill" : "eye.fill")
                                        .foregroundColor(.gray)
                                }
                                Spacer()
                                    .frame(width:7)
                            }
                        
                    }
                    .background(Color.white.opacity(0.8))
                    .cornerRadius(8)
                    HStack {
                        Text("Angemeldet bleiben")
                        Image(systemName: viewModel.stayLoggedIn ? "checkmark.circle.fill" : "circle")
                            .foregroundColor(viewModel.stayLoggedIn ? .blue : .gray)
                            .onTapGesture {
                                if viewModel.stayLoggedIn {
                                    viewModel.stayLoggedIn = false
                                } else {
                                    viewModel.stayLoggedIn = true
                                }
                            }
                    }
                    .padding(.horizontal)
                    .padding(.vertical,3)
                    .background(Color.white.opacity(0.7))
                    .cornerRadius(8)
                    .padding()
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
                            .padding()
                            .frame(maxWidth: .infinity)
                            .background(Color.blue)
                            .cornerRadius(8)
                            .foregroundStyle(.white)
                    }
                }
                .frame(maxWidth: 600)
                .padding(.horizontal)
                .multilineTextAlignment(.center)
                
                Spacer()
            }
            .frame(maxWidth: .infinity, alignment: .center)
        }
    }
}


//var email: String = "testuser@mail.com"
//var password: String = "test123"
#Preview {
    LogInView()
        .environmentObject(LoginViewModel())
}
