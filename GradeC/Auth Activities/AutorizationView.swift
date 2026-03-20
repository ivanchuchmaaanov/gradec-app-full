//
//  AutorizationView.swift
//  GradeC
//
//  Created by Иван Чучманов on 18.02.2026.
//

import SwiftUI
import Foundation
import FirebaseAuth

struct AutorizationView: View {
    
    @State var email: String = ""
    @State var password: String = ""
    @State private var goToSignUp: Bool = false
    @EnvironmentObject var appViewModel: AppViewModel
    
    @ObservedObject private var dataShare = SharedData()
    
  
    
    var body: some View {
        NavigationStack{
            VStack{
                
                VStack{
                    
                    HStack{
                         
                        Text("Sign In")
                            .foregroundColor(dataShare.textColor)
                            .font(Font.custom("Inter", size: 38))
                            .bold()
                        
                        Spacer()
                    }
                    
                    HStack{
                        
                        Text("Welcome back. Please enter your details.")
                            .foregroundColor(dataShare.milkyHoney)
                            .font(Font.custom("Inter", size: 16))
                            
                        Spacer()
                    }
                }
                .padding(.top, 70)
                .padding(.horizontal, 20)
                
                HStack{
                    
                    Text("EMAIL ADDRESS")
                        .foregroundColor(dataShare.milkyHoney)
                        .font(Font.custom("Inter", size: 14))
                        .bold()
                    
                    Spacer()
                }
                .padding(.top, 50)
                .padding(.horizontal, 35)
                
                TextField("", text: $email)
                    .padding()
                    .foregroundColor(dataShare.textColor)
                    .glassEffect()
                    .padding(.horizontal, 35)
                    .keyboardType(.emailAddress)
                    .submitLabel(.done)
                
                HStack{
                    
                    Text("PASSWORD")
                        .foregroundColor(dataShare.milkyHoney)
                        .font(Font.custom("Inter", size: 14))
                        .bold()
                    
                    Spacer()
                }
                .padding(.top, 10)
                .padding(.horizontal, 35)
                
                TextField("", text: $password)
                    .padding()
                    .foregroundColor(dataShare.textColor)
                    .glassEffect()
                    .padding(.horizontal, 35)
                    .keyboardType(.emailAddress)
                    .submitLabel(.done)
                
                HStack{
                    
                    Spacer()
                    
                    Button("Forgot password?"){
                        
                    }
                    .foregroundColor(dataShare.orange)
                    .font(Font.custom("Inter", size: 14))
                    .bold()
                }
                .padding(.horizontal, 45)
                .padding(.top, 5)
                
                Button{
                    Task{
                    if email != "" && password != "" {
                        
                            do{
                                try await login(email, password)
                                UserDefaults.standard.set(true, forKey: "isLogin")
                                appViewModel.isLogin = true
                            } catch{
                                print(error.localizedDescription)
                            }
                        }
                    }
                } label : {
                    HStack{
                        
                        Text("Sign In")
                        
                        Image(systemName: "")
                    }
                    .frame(width: 324, height: 64)
                    .foregroundColor(.white)
                    .background(dataShare.orange)
                    .font(Font.custom("Inter", size: 20))
                    .bold()
                    .cornerRadius(25)
                    .shadow(color: dataShare.orange.opacity(0.8), radius: 15)
                }
                .padding(.top, 70)
                
                ZStack{
                    
                    Divider()
                        .padding(.horizontal, 15)
                    
                    Text("OR CONTINUE WITH")
                        .foregroundColor(dataShare.textColor)
                        .font(Font.custom("Inter", size: 14))
                        .bold()
                }
                .padding(.top, 50)
                
                HStack{
                    
                    Button{
                        
                    } label : {
                        HStack{
                            
                            Image(systemName: "")
                            
                            Text("Google")
                                .font(Font.custom("Inter", size: 16))
                                .bold()
                        }
                        .frame(width: 163, height: 56)
                        .background(dataShare.customGray)
                        .cornerRadius(25)
                        .overlay(
                            RoundedRectangle(cornerRadius: 25)
                                .stroke(.gray, lineWidth: 0.5)
                        )
                        .shadow(radius: 15)
                    }
                    
                    Spacer()
                    
                    Button{
                        
                    } label : {
                        HStack{
                            
                            Image(systemName: "apple.logo")
                            
                            Text("Apple")
                                .font(Font.custom("Inter", size: 16))
                                .bold()
                        }
                        .frame(width: 163, height: 56)
                        .background(dataShare.customGray)
                        .cornerRadius(25)
                        .overlay(
                            RoundedRectangle(cornerRadius: 25)
                                .stroke(.gray, lineWidth: 0.5)
                        )
                        .shadow(radius: 15)
                    }
                }
                .padding(.horizontal, 40)
                .foregroundColor(dataShare.textColor)
                .padding(.top, 5)
                
                Spacer()
                
                HStack{
                    
                    Text("Don't have an account?")
                        .foregroundColor(dataShare.milkyHoney)
                    
                    Button("Sign Up"){
                        goToSignUp = true
                    }
                    .foregroundColor(dataShare.orange)
                    .navigationDestination(isPresented: $goToSignUp){
                        SignUpView()
                    }
                }
                .font(Font.custom("Inter", size: 14))
                .bold()
            }
            .background(Image("loginViewBg").resizable().scaledToFill())
        }
        .ignoresSafeArea()
    }
}

#Preview {
    AutorizationView()
        .environmentObject(AppViewModel())
}
