//
//  ProfileSettings.swift
//  GradeC
//
//  Created by Иван Чучманов on 04.02.2026.
//

import SwiftUI
import PhotosUI
import Foundation

struct ProfileSettings: View {
    
    @State var userN: String = ""
    @State var userS: String = ""
    @State private var userName = ""
    @State private var subscriptionStatus = "Free"
    
    @EnvironmentObject private var avatarStore: AvatarStore
    @State private var selectedItem: PhotosPickerItem?
    @EnvironmentObject var appViewModel: AppViewModel
    @ObservedObject private var dataShare = SharedData()
    
    @State private var userNameParts: [Substring] = []
    var body: some View {
        VStack(spacing: 0) {
            
            // MARK: - Avatar Section
            VStack {
                
                Text("Profile Settings")
                    .foregroundColor(dataShare.textColor)
                    .font(Font.custom("Inter", size: 22))
                    .bold()
                
                PhotosPicker(selection: $selectedItem, matching: .images) {
                    ZStack {
                        Circle()
                            .frame(maxWidth: 128, maxHeight: 128)
                            .foregroundStyle(dataShare.orange)
                            .shadow(color: dataShare.orange, radius: 15)
                        
                        Circle()
                            .frame(maxWidth: 123, maxHeight: 123)
                            .foregroundColor(Color(.sRGB, red: 27/255, green: 27/255, blue: 27/255))
                        
                        if let uiImage = avatarStore.image {
                            Image(uiImage: uiImage)
                                .resizable()
                                .scaledToFill()
                                .frame(maxWidth: 116, maxHeight: 116)
                                .clipShape(Circle())
                        } else {
                            ZStack {
                                Circle()
                                    .scaledToFill()
                                    .frame(maxWidth: 116, maxHeight: 116)
                                    .background(.clear)
                                
                                Text("ST")
                                    .foregroundColor(dataShare.textColor)
                            }
                        }
                        
                        Image(systemName: "pencil")
                            .resizable()
                            .padding(15)
                            .frame(maxWidth: 45, maxHeight: 45)
                            .glassEffect()
                            .foregroundColor(dataShare.textColor)
                            .offset(x: 40, y: 45)
                    }
                }
                .onChange(of: selectedItem) { _, newValue in
                    Task {
                        do {
                            guard let item = newValue else { return }
                            guard let data = try await item.loadTransferable(type: Data.self) else { return }
                            guard let image = UIImage(data: data) else { return }
                            
                            await MainActor.run {
                                avatarStore.update(with: image)
                            }
                        } catch {
                            print("Image load failed:", error)
                        }
                    }
                }
                .padding(.top, 50)
            }
            .offset(y: -40)
            
            
            // MARK: - User Name
            VStack{
                
                Text(userName)
                    .task{
                        do{
                            userName = try await getName()
                        } catch{
                            print(error.localizedDescription)
                        }
                    }
                    .font(Font.custom("Inter", size: 18))
                    .foregroundColor(dataShare.textColor)
                    .bold()
                
                Text(subscriptionStatus)
                    .task {
                        do{
                            subscriptionStatus = try await getSubscriptionStatus()
                        } catch{
                            print(error.localizedDescription)
                        }
                    }
                    .foregroundColor(dataShare.orange)
                    .font(Font.custom("Inter", size: 16))
                    .bold()
            }
            
            // MARK: - Name Fields
            HStack{
                
                Text("ACCOUNT DETAILS")
                    .foregroundColor(dataShare.milkyHoney)
                    .font(Font.custom("Inter", size: 12))
                    .kerning(2)
                    .padding(.leading, 15)
                
                Spacer()
            }
            .frame(width: 318)
            .padding(.top, 30)
            
            VStack {
                
                VStack{
                    HStack {
                        TextField("Name", text: $userN)
                            .padding()
                            .glassEffect()
                            .padding(.horizontal, 30)
                        
                        Spacer()
                    }
                    .padding(.top, 15)
                    
                    Divider()
                        .padding(.horizontal, 15)
                        .offset(y: 13)
                    
                    HStack {
                        TextField("Surname", text: $userS)
                            .padding()
                            .glassEffect()
                            .padding(.horizontal, 30)
                    }
                    .padding(.top, 20)
                    .padding(.bottom, 15)
                }
                .frame(width: 318)
                .frame(idealHeight: 170)
                .background(dataShare.customGray)
                .cornerRadius(32)
                .overlay(
                    RoundedRectangle(cornerRadius: 32)
                        .stroke(.gray.opacity(0.8), lineWidth: 0.5)
                )
                .shadow(radius: 15)
                .task{
                    
                    do{
                       
                        userName = try await getName()
                        userNameParts = userName.split(separator: " ")
                        
                        if !userNameParts.isEmpty {

                            userN = String(userNameParts[0])
                            userS = String(userNameParts[1])
                        }
                    } catch{
                        print(error.localizedDescription)
                    }
                }
            }
            .padding(.top, 7)
            
            Spacer()
            
            Button{
                
                if !userN.isEmpty && !userS.isEmpty{
                    
                    Task {
                        
                        do {
                            
                            try await setNames(firsName: userN, lastName: userS)
                        } catch {
                            
                            print(error.localizedDescription)
                        }
                    }
                }
            } label : {
                
                HStack{
                    
                    Text("Save Settings")
                        .foregroundColor(.white)
                        .font(Font.custom("Inter", size: 18))
                        .bold()
                }
                .frame(width: 318, height: 45)
                .background(dataShare.orange.opacity(0.08))
                .cornerRadius(9999)
                .overlay(
                    RoundedRectangle(cornerRadius: 9999)
                        .stroke(dataShare.orange, lineWidth: 0.5)
                )
                .shadow(color: dataShare.orange, radius: 15)
            }
            .padding(.bottom, 45)
        }
        .frame(maxWidth: .infinity)
        .background(Color(.sRGB, red: 27/255, green: 27/255, blue: 27/255))
    }
}

#Preview {
    ProfileSettings()
        .environmentObject(AvatarStore())
}
