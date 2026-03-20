//
//  SignUpView.swift
//  GradeC
//
//  Created by Иван Чучманов on 18.02.2026.
//

import SwiftUI
import Foundation
import FirebaseAuth


struct SignUpView: View {
    
    @State private var email: String = ""
    @State private var password: String = ""
    @State private var passwordConfirmation: String = ""
    @State private var lastName: String = ""
    @State private var firstName: String = ""
    @State private var errorSignUp: Bool = false
    @State private var signUpSuccess: Bool = false
    @State private var errorText: String = ""
    @State private var signUpStep = "1"
    @State private var agreeWithPolicy: Bool = false
    
    
    @State private var verifCode = "123456"
    @State private var fieledFields = [
        "Email" : true,
        "Password" : true,
        "PasswordC" : true
    ]
    
    
    @EnvironmentObject var appViewModel: AppViewModel
    @ObservedObject private var dataShare = SharedData()
    
    var body: some View {
        VStack{
            
            HStack{
                Spacer()
                
                Text(" Step \(signUpStep) of 3")
                    .foregroundColor(dataShare.orange)
                    .font(Font.custom("Inter", size: 12))
                    .bold()
                    .padding(.trailing, 25)
                    .padding(.top, 75)
            }
            
            HStack{
                
                Text("Create\nAccount")
                    .multilineTextAlignment(.leading)
                    .font(Font.custom("Inter", size: 38))
                    .bold()
                    .foregroundColor(dataShare.textColor)
                
                Spacer()
            }
            .padding(.horizontal, 20)
            .padding(.top, 45)
            
            HStack{
                
                Text("Join our community of innovators and\nstart your journey today.")
                    .foregroundColor(dataShare.milkyHoney)
                    .font(Font.custom("Inter", size: 16))
                
                Spacer()
            }
            .padding(.horizontal, 20)
           
            HStack{
                
                Text("FULL NAME")
                    .foregroundColor(.gray)
                    .font(Font.custom("Inter", size: 16))
                    .bold()
                
                Spacer()
            }
            .padding(.horizontal, 20)
            .padding(.top, 40)
            
            TextField("John Doe", text: $firstName)
                .padding()
                .glassEffect()
                .padding(.horizontal, 20)
                .foregroundColor(dataShare.textColor)
                .font(Font.custom("Inter", size: 16))
                .submitLabel(.done)
            
            HStack{
                
                Text("EMAIL")
                    .foregroundColor(.gray)
                    .font(Font.custom("Inter", size: 16))
                    .bold()
                
                Spacer()
            }
            .padding(.horizontal, 20)
            .padding(.top, 10)
            
            TextField("name @example.com", text: $email)
                .padding()
                .glassEffect()
                .padding(.horizontal, 20)
                .foregroundColor(dataShare.textColor)
                .font(Font.custom("Inter", size: 16))
                .keyboardType(.emailAddress)
                .submitLabel(.done)
            
            HStack{
                
                Text("PASSWORD")
                    .foregroundColor(.gray)
                    .font(Font.custom("Inter", size: 16))
                    .bold()
                
                Spacer()
            }
            .padding(.horizontal, 20)
            .padding(.top, 10)
            
            TextField("********", text: $firstName)
                .padding()
                .glassEffect()
                .padding(.horizontal, 20)
                .foregroundColor(dataShare.textColor)
                .font(Font.custom("Inter", size: 16))
                .submitLabel(.done)
            
            HStack{
                
                Button{
                    
                    if agreeWithPolicy { agreeWithPolicy = false}
                    else { agreeWithPolicy = true}
                    
                } label: {
                    
                    ZStack{
                        
                        Rectangle()
                            .fill(dataShare.customGray)
                            .frame(width: 25, height: 25)
                            .cornerRadius(5)
                        
                        Image(systemName: "checkmark")
                            .foregroundColor(dataShare.orange)
                            .shadow(color: dataShare.orange, radius: 5)
                            .opacity(agreeWithPolicy ? 1 : 0)
                        
                    }
                }
                
                Text("I agree to the Terms of Service and\nPrivacy Policy.")
                    .foregroundColor(dataShare.milkyHoney)
                    .font(Font.custom("Inter", size: 16))
                    .padding(.leading, 20)
            }
            .padding(.top, 20)
            
            Spacer()
            
            Button{
                if email != "" && password != "" && firstName != ""{
                    
                    Task{
                        do{
                            try await  register(email, password, firstName, lastName)
                            print("SignUp success!")
                            signUpSuccess = true
                        } catch {
                            print(error.localizedDescription)
                            errorText = error.localizedDescription
                            errorSignUp = true
                        }
                        
                    }
                }
                
            } label : {
                HStack{
  
                    Text("Sign Up")
                    
                    Image(systemName: "arrow.right")
                }
                .frame(width: 324, height: 64)
                .foregroundColor(.white)
                .background(dataShare.orange)
                .font(Font.custom("Inter", size: 20))
                .bold()
                .cornerRadius(25)
                .shadow(color: dataShare.orange.opacity(0.8), radius: 15)
            }
            .padding(.bottom, 30)
            .alert("Account created!", isPresented: $signUpSuccess){
                Button("Ok", role: .cancel){
                    
                }
            } message : {
                Text("You've created an account. You can now log in.")
            }
            .alert("Error SignUp", isPresented: $errorSignUp){
                Button("Ok", role: .cancel){
                    
                }
            } message : {
                Text(errorText)
            }
        }
        .background(Image("bg").resizable().scaledToFill())
        .ignoresSafeArea()
    }
}

#Preview {
    SignUpView()
}
