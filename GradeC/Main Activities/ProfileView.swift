//
//  ProfileView.swift
//  GradeC
//
//  Created by Иван Чучманов on 22.01.2026.
//

import SwiftUI
import Foundation

struct ProfileView: View {

    @State private var goToProfileSettins = false
    @State private var fullName: String = "Student"
    @State private var educationLevel: String = "None"
    @State private var complitedCourses: String = "14"
    @State private var targetGPA: String = ""
    @State private var appTheme: String = "Dark"
    @EnvironmentObject private var avatarStore: AvatarStore

    @ObservedObject var data: SharedData
    @Binding var notificationState: Bool
    @Binding var backUpToIcloud: Bool

    @EnvironmentObject var appViewModel: AppViewModel
    
    @State private var goToNotificationSettings: Bool = false
    @State private var goToAccountDetails: Bool = false
    @State private var goToAppThemeSettings: Bool = false
    @State private var goToGPAGoal: Bool = false
    @State private var gradeUpdatesNotifications: Bool = false
    @State private var upcomingEventsNotifications: Bool = false
    @State private var courseAnnoncementsNOtificoations: Bool = false
    @State private var peerMessagesNotifications: Bool = false
    @State private var dailyRemindersNotifications: Bool = false

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 0) {
                    
                    HStack{
                        Text("Profile")
                            .foregroundColor(data.textColor)
                            .font(Font.custom("Inter", size: 22))
                            .bold()
                    }
                    .padding(.top, 5)
                    
                    Button {
                        goToProfileSettins = true
                    } label: {
                        
                        ZStack {
                            Circle()
                                .fill(.clear)
                                .frame(width: 120, height: 120)
                                .overlay(
                                    Circle()
                                        .stroke(data.orange, lineWidth: 3)
                                        .shadow(color: data.orange, radius: 15)
                                )
                                .padding(30)
                            
                            
                            if let uiImage = avatarStore.image {
                                Image(uiImage: uiImage)
                                    .resizable()
                                    .scaledToFill()
                                    .frame(
                                        maxWidth: 112,
                                        maxHeight: 112
                                    )
                                    .clipShape(Circle())
                                
                            } else {
                                Circle()
                                    .fill(.white)
                                    .scaledToFill()
                                    .frame(
                                        maxWidth: 100,
                                        maxHeight: 100
                                    )
                                    .clipShape(Circle())
                                
                                Text("ST")
                                    .font(Font.custom("Inter", size: 20))
                                    .foregroundColor(data.textColor)
                            }
                        }
                    }
                    .navigationDestination(isPresented: $goToProfileSettins) {
                        ProfileSettings()
                            .environmentObject(AppViewModel())
                    }
                    .padding(.top, 30)
                    
                    VStack{
                        Text(fullName)
                            .foregroundColor(data.textColor)
                            .font(Font.custom("Inter", size: 24))
                            .task {

                                if ProcessInfo.processInfo.environment["XCODE_RUNNING_FOR_PREVIEWS"] == "1" {
                                    fullName = "Preview Student"
                                    return
                                }

                                do{
                                    fullName = try await getName()
                                } catch {
                                    print(error.localizedDescription)
                                }
                            }
                            .padding(.top, 5)
                            .bold()
                        
                        Text("School Level: \(educationLevel)")
                            .foregroundColor(data.milkyHoney)
                            .font(Font.custom("Inter", size: 14))
                            .task {

                                if ProcessInfo.processInfo.environment["XCODE_RUNNING_FOR_PREVIEWS"] == "1" {
                                    educationLevel = "High School"
                                    return
                                }

                                do{
                                    educationLevel = try await getEducationLevel()
                                } catch {
                                    print(error.localizedDescription)
                                }
                            }
                    }
                    .offset(y: -15)
                    
                    HStack{
                        VStack{
                            Image(systemName: "graduationcap")
                                .resizable()
                                .frame(width: 25, height: 25)
                                .foregroundColor(data.textColor)
                                .offset(y: -3)
                            
                            Text(complitedCourses)
                                .font(Font.custom("Inter", size: 30))
                                .bold()
                                .foregroundColor(data.textColor)
                                .offset(y: -10)
                            
                            Text("COURSES\nCOMPLITED")
                                .multilineTextAlignment(.center)
                                .foregroundColor(data.milkyHoney)
                                .font(Font.custom("Inter", size: 10))
                                .offset(y: -5)
                                .kerning(1)
                        }
                        .frame(width: 149, height: 142)
                        .background(Color(.sRGB, red: 42/255, green: 42/255, blue: 42/255))
                        .cornerRadius(32)
                        .overlay(
                            RoundedRectangle(cornerRadius: 32)
                                .stroke(.gray.opacity(0.8), lineWidth: 0.5)
                        )
                        .shadow(radius: 15)
                        
                        Spacer()
                        
                        Button{
                            goToGPAGoal = true
                        } label : {
                            VStack{
                                
                                Image(systemName: "medal.star")
                                    .resizable()
                                    .frame(width: 25, height: 40)
                                    .foregroundColor(data.orange)
                                    .offset(y: -3)
                                    .shadow(color: data.orange, radius: 10)
                                
                                Text(targetGPA)
                                    .font(Font.custom("Inter", size: 30))
                                    .bold()
                                    .foregroundColor(data.orange)
                                    .offset(y: -10)
                                    .task {

                                        if ProcessInfo.processInfo.environment["XCODE_RUNNING_FOR_PREVIEWS"] == "1" {
                                            targetGPA = "4.0"
                                            return
                                        }

                                        do {
                                            targetGPA = try await getGPATarget()
                                        } catch {
                                            print(error.localizedDescription)
                                        }
                                    }
                                
                                Text("TARGET\nGPA")
                                    .multilineTextAlignment(.center)
                                    .foregroundColor(data.milkyHoney)
                                    .font(Font.custom("Inter", size: 10))
                                    .offset(y: -5)
                                    .kerning(1)
                            }
                            .frame(width: 149, height: 142)
                            .background(Color(.sRGB, red: 42/255, green: 42/255, blue: 42/255))
                            .cornerRadius(32)
                            .overlay(
                                RoundedRectangle(cornerRadius: 32)
                                    .stroke(.gray.opacity(0.8), lineWidth: 0.5)
                            )
                            .shadow(radius: 15)
                            .sheet(isPresented: $goToGPAGoal){
                                VStack{
                                    
                                    Text("Set Target GPA")
                                        .foregroundColor(data.textColor)
                                        .font(Font.custom("Inter", size: 22))
                                        .padding(.top, 40)
                                        .bold()
                                    
                                    Spacer()
                                    
                                    ZStack{
                                        
                                        TextField("", text: $targetGPA)
                                            .padding()
                                            .glassEffect()
                                            .padding(.horizontal, 35)
                                            .font(Font.custom("Inter", size: 14))
                                            .foregroundColor(data.textColor)
                                            .bold()
                                            .submitLabel(.done)
                                        
                                        Text("TARGET GPA")
                                            .foregroundColor(data.milkyHoney)
                                            .kerning(1)
                                            .background(Color(.sRGB, red: 27/255, green: 27/255, blue: 27/255))
                                            .font(Font.custom("Inter", size: 11))
                                            .offset(x: -90, y: -25)
                                        
                                        Image(systemName: "medal.star")
                                            .resizable()
                                            .frame(width: 15, height: 22)
                                            .foregroundColor(.gray.opacity(0.3))
                                            .bold()
                                            .offset(x: -140)
                                    }
                                    
                                    Button("Set"){
                                        Task{
                                            
                                            do{
                                                
                                                try await setGPATarget(gpaTarget: Double(targetGPA) ?? 4.0)
                                            } catch {
                                                print(error.localizedDescription)
                                            }
                                        }
                                    }
                                    .padding()
                                    .buttonStyle(.glassProminent)
                                    .padding(.top, 25)
                                    
                                    Spacer()
                                }
                                .frame(maxWidth: .infinity)
                                .background(Image("loginViewBg").resizable().scaledToFill())
                            }
                        }
                    }
                    .padding(.top, 40)
                    .padding(.horizontal, 40)
                    
                    HStack{
                        
                        Text("ACCOUNT SETTINGS")
                            .foregroundColor(data.milkyHoney)
                            .font(Font.custom("Inter", size: 12))
                            .bold()
                            .kerning(3)
                        
                        
                        Spacer()
                    }
                    .padding(.horizontal, 50)
                    .padding(.top, 30)
                    
                    VStack{
                        Spacer()
                        
                        Button{
                            goToNotificationSettings = true
                        } label : {
                            
                            HStack{
                                
                                ZStack{
                                    Rectangle()
                                        .fill(data.orange.opacity(0.08))
                                        .frame(width: 48, height: 48)
                                        .cornerRadius(20)
                                        .overlay(
                                            RoundedRectangle(cornerRadius: 20)
                                                .stroke(data.orange, lineWidth: 0.5)
                                        )
                                        .shadow(color: data.orange, radius: 15)
                                    
                                    Image(systemName: "bell")
                                        .foregroundColor(data.orange)
                                }
                                
                                Spacer()
                                
                                HStack{
                                    
                                    Text("Notifications")
                                        .foregroundColor(data.textColor)
                                        .font(Font.custom("Inter", size: 15))
                                        .bold()
                                    
                                    Spacer()
                                }
                                .padding(.leading, 15)
                                
                                Spacer()
                                
                                Image(systemName: "arrow.right")
                                    .foregroundColor(.gray.opacity(0.3))
                            }
                            .padding(.horizontal, 20)
                            .padding(.top, 25)
                        }
                        .frame(height: 81)
                        .sheet(isPresented: $goToNotificationSettings){
                            VStack{
                                
                                Text("Notifications")
                                    .foregroundColor(data.textColor)
                                    .font(Font.custom("Inter", size: 18))
                                    .bold()
                                    .padding(.top, 20)
                                
                                HStack{
                                    
                                    Text("ACADEMIC ALERTS")
                                        .font(Font.custom("Inter", size: 12))
                                        .foregroundColor(data.milkyHoney)
                                        .kerning(1)
                                    
                                    Spacer()
                                }
                                .padding(.horizontal, 35)
                                .padding(.top, 40)
                                
                                VStack{
                                    
                                    Spacer()
                                    
                                    HStack{
                                        
                                        ZStack{
                                            
                                            Rectangle()
                                                .fill(data.orange.opacity(0.08))
                                                .frame(width: 38, height: 38)
                                                .cornerRadius(15)
                                                .overlay(
                                                    RoundedRectangle(cornerRadius: 15)
                                                        .stroke(data.orange, lineWidth: 0.5)
                                                )
                                            
                                            Image(systemName: "graduationcap")
                                                .foregroundColor(data.orange)
                                                .bold()
                                        }
                                        .shadow(color: data.orange, radius: 15)

                                        
                                        Text("Grade Updates")
                                            .foregroundColor(data.textColor)
                                            .font(Font.custom("Inter", size: 14))
                                            .bold()
                                            .padding(.leading, 10)
                                        
                                        Spacer()
                                        
                                        Toggle("", isOn: $gradeUpdatesNotifications)
                                    }
                                    .frame(height: 68)
                                    .padding(.horizontal, 10)
                                    .offset(y: 15)
                                    
                                    Divider()
                                        .padding(.horizontal, 15)
                                    
                                    HStack{
                                        
                                        ZStack{
                                            
                                            Rectangle()
                                                .fill(data.orange.opacity(0.08))
                                                .frame(width: 38, height: 38)
                                                .cornerRadius(15)
                                                .overlay(
                                                    RoundedRectangle(cornerRadius: 15)
                                                        .stroke(data.orange, lineWidth: 0.5)
                                                )
                                            
                                            Image(systemName: "calendar")
                                                .foregroundColor(data.orange)
                                                .bold()
                                        }
                                        .shadow(color: data.orange, radius: 15)

                                        Text("Upcoming Deadlines")
                                            .foregroundColor(data.textColor)
                                            .font(Font.custom("Inter", size: 14))
                                            .bold()
                                            .padding(.leading, 10)
                                        
                                        Spacer()
                                        
                                        Toggle("", isOn: $upcomingEventsNotifications)
                                    }
                                    .frame(height: 68)
                                    .padding(.horizontal, 10)
                                    
                                    Divider()
                                        .padding(.horizontal, 15)
                                
                                    HStack{
                                        
                                        ZStack{
                                            
                                            Rectangle()
                                                .fill(data.orange.opacity(0.08))
                                                .frame(width: 38, height: 38)
                                                .cornerRadius(15)
                                                .overlay(
                                                    RoundedRectangle(cornerRadius: 15)
                                                        .stroke(data.orange, lineWidth: 0.5)
                                                )
                                            
                                            Image(systemName: "megaphone")
                                                .foregroundColor(data.orange)
                                                .bold()
                                        }
                                        .shadow(color: data.orange, radius: 15)

                                        Text("Announcement")
                                            .foregroundColor(data.textColor)
                                            .font(Font.custom("Inter", size: 14))
                                            .bold()
                                            .padding(.leading, 10)
                                        
                                        Spacer()
                                        
                                        Toggle("", isOn: $courseAnnoncementsNOtificoations)
                                    }
                                    .frame(height: 68)
                                    .padding(.horizontal, 10)
                                    .offset(y: -15)
                                    
                                    Spacer()
                                }
                                .frame(width: 318, height: 215)
                                .background(data.customGray)
                                .cornerRadius(32)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 32)
                                        .stroke(.gray.opacity(0.8), lineWidth: 0.5)
                                )
                                .shadow(radius: 15)
                                .padding(.top, 8)
                                
                                Text("Get notified about changes to your academic progress\nand important course-wide updates.")
                                    .foregroundColor(data.milkyHoney)
                                    .font(Font.custom("Inter", size: 10))
                                    .padding(.top, 5)
                                    .frame(width: 318)
                                
                                HStack{
                                    
                                    Text("PRODUCTIVITY")
                                        .kerning(1)
                                        .foregroundColor(data.milkyHoney)
                                        .font(Font.custom("Inter", size: 12))
                                        .padding(.top, 20)
                                    
                                    
                                    Spacer()
                                }
                                .padding(.horizontal, 35)
                                    
                                    VStack{
                                        
                                        Spacer()
                                        
                                        HStack{
                                            
                                            ZStack{
                                                
                                                Rectangle()
                                                    .fill(data.orange.opacity(0.08))
                                                    .frame(width: 38, height: 38)
                                                    .cornerRadius(15)
                                                    .overlay(
                                                        RoundedRectangle(cornerRadius: 15)
                                                            .stroke(data.orange, lineWidth: 0.5)
                                                    )
                                                
                                                Image(systemName: "alarm")
                                                    .foregroundColor(data.orange)
                                                    .bold()
                                            }
                                            .shadow(color: data.orange, radius: 15)

                                            
                                            Text("Daily Reminders")
                                                .foregroundColor(data.textColor)
                                                .font(Font.custom("Inter", size: 14))
                                                .bold()
                                                .padding(.leading, 10)
                                            
                                            Spacer()
                                            
                                            Toggle("", isOn: $dailyRemindersNotifications)
                                        }
                                        .frame(height: 68)
                                        .padding(.horizontal, 10)
                                        .offset(y: 8)
                                        
                                        Divider()
                                            .padding(.horizontal, 15)
                                        
                                        HStack{
                                            
                                            ZStack{
                                                
                                                Rectangle()
                                                    .fill(data.orange.opacity(0.08))
                                                    .frame(width: 38, height: 38)
                                                    .cornerRadius(15)
                                                    .overlay(
                                                        RoundedRectangle(cornerRadius: 15)
                                                            .stroke(data.orange, lineWidth: 0.5)
                                                    )
                                                
                                                Image(systemName: "message")
                                                    .foregroundColor(data.orange)
                                                    .bold()
                                            }
                                            .shadow(color: data.orange, radius: 15)

                                            Text("Peer Messages")
                                                .foregroundColor(data.textColor)
                                                .font(Font.custom("Inter", size: 14))
                                                .bold()
                                                .padding(.leading, 10)
                                            
                                            Spacer()
                                            
                                            Toggle("", isOn: $peerMessagesNotifications)
                                        }
                                        .frame(height: 68)
                                        .padding(.horizontal, 10)
                                        .offset(y: -8)
                                        
                                        Spacer()
                                    }
                                    .frame(width: 318, height: 140)
                                    .background(data.customGray)
                                    .cornerRadius(32)
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 32)
                                            .stroke(.gray.opacity(0.8), lineWidth: 0.5)
                                    )
                                    .shadow(radius: 15)
                                    .padding(.top, 8)

                                Spacer()
                                
                                Button{
                                    //UserDefaults Settings
                                } label : {
                                    HStack{
                                        Text("Save Settings")
                                            .foregroundColor(.white)
                                            .font(Font.custom("Inter", size: 16))
                                            .bold()
                                    }
                                    .frame(width: 318, height: 45)
                                    .background(data.orange.opacity(0.08))
                                    .cornerRadius(9999)
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 9999)
                                            .stroke(data.orange, lineWidth: 0.5)
                                    )
                                    .shadow(color: data.orange, radius: 15)
                                }
                                .padding(.bottom, 25)
                            }
                            .frame(maxWidth: .infinity)
                            .background(Color(.sRGB, red: 27/255, green: 27/255, blue: 27/255))
                        }
                        
                        Divider()
                        
                        Button{
                            goToAccountDetails = true
                        } label: {
                            
                            HStack{
                                ZStack{
                                    Rectangle()
                                        .fill(data.orange.opacity(0.08))
                                        .frame(width: 48, height: 48)
                                        .cornerRadius(20)
                                        .overlay(
                                            RoundedRectangle(cornerRadius: 20)
                                                .stroke(data.orange, lineWidth: 0.5)
                                        )
                                        .shadow(color: data.orange, radius: 15)
                                    
                                    Image(systemName: "person")
                                        .foregroundColor(data.orange)
                                }
                                
                                Spacer()
                                
                                HStack{
                                    
                                    Text("Account Details")
                                        .foregroundColor(data.textColor)
                                        .font(Font.custom("Inter", size: 15))
                                        .bold()
                                    
                                    Spacer()
                                }
                                .padding(.leading, 15)
                                
                                Spacer()
                                
                                Image(systemName: "arrow.right")
                                    .foregroundColor(.gray.opacity(0.3))
                            }
                            .padding(.horizontal, 20)
                        }
                        .frame(height: 81)
                        .navigationDestination(isPresented: $goToAccountDetails){
                            ProfileSettings()
                        }
                        
                        Divider()
                        
                        Button{
                            
                        } label : {
                            
                            HStack{
                                ZStack{
                                    Rectangle()
                                        .fill(data.orange.opacity(0.08))
                                        .frame(width: 48, height: 48)
                                        .cornerRadius(20)
                                        .overlay(
                                            RoundedRectangle(cornerRadius: 20)
                                                .stroke(data.orange, lineWidth: 0.5)
                                        )
                                        .shadow(color: data.orange, radius: 15)
                                    
                                    Image(systemName: "paintpalette")
                                        .foregroundColor(data.orange)
                                }
                                
                                Spacer()
                                
                                HStack{
                                    
                                    Text("App Theme")
                                        .foregroundColor(data.textColor)
                                        .font(Font.custom("Inter", size: 15))
                                        .bold()
                                    
                                    Spacer()
                                }
                                .padding(.leading, 15)
                                
                                Spacer()
                                
                                Text(appTheme)
                                    .foregroundColor(data.orange)
                                    .font(Font.custom("Inter", size: 13))
                                    .bold()
                                    .frame(width: 53, height: 28)
                                    .background(data.orange.opacity(0.08))
                                    .cornerRadius(9999)
                                
                                Image(systemName: "arrow.right")
                                    .foregroundColor(.gray.opacity(0.3))
                            }
                            .padding(.horizontal, 20)
                            .padding(.bottom, 25)
                        }
                        .frame(height: 80)
                        
                        Spacer()
                    }
                    .frame(width: 318, height: 244)
                    .background(data.customGray)
                    .cornerRadius(32)
                    .overlay(
                        RoundedRectangle(cornerRadius: 32)
                            .stroke(.gray.opacity(0.8), lineWidth: 0.5)
                    )
                    .shadow(radius: 15)
                    .padding(.top, 15)
                    
                    Button{
                        UserDefaults.standard.set(false, forKey: "isLogin")
                        appViewModel.isLogin = false
                    } label : {
                        HStack{
                            Image(systemName: "iphone.and.arrow.right.outward")
                                .foregroundColor(.red)
                            
                            Text("Sign Out")
                                .foregroundColor(.red)
                                .font(Font.custom("Inter", size: 16))
                                .bold()
                        }
                        .frame(width: 318, height: 58)
                        .background(data.customGray)
                        .cornerRadius(24)
                        .overlay(
                            RoundedRectangle(cornerRadius: 24)
                                .stroke(.red, lineWidth: 0.5)
                        )
                        .padding(.horizontal, 20)
                        .shadow(color: .red.opacity(0.3), radius: 20)
                        .padding(.bottom, 50)
                    }
                    .padding(.top, 50)
                }
            }
            .frame(maxWidth: .infinity)
            .background(Color(.sRGB, red: 27/255, green: 27/255, blue: 27/255))
            .overlay(alignment: .top) {
                GeometryReader { geo in
                    ZStack {
                        Rectangle()
                            .fill(.ultraThinMaterial)
                            .blur(radius: 10)

                        LinearGradient(
                            colors: [
                                .black.opacity(0.3),
                                .black.opacity(0.15),
                                .clear
                            ],
                            startPoint: .top,
                            endPoint: .bottom
                        )
                    }
                    .offset(y: -15)
                    .frame(height: geo.safeAreaInsets.top)
                    .ignoresSafeArea(edges: .top)
                }
            }
            .scrollIndicators(.hidden)
        }
    }
}



#Preview {
    struct PreviewWrapper: View {

        @State var notificationState = true
        @StateObject var data = SharedData()
        @State var backUoToIcloud = false

        var body: some View {
            ProfileView(
                data: data,
                notificationState: $notificationState,
                backUpToIcloud: $backUoToIcloud
            )
            .environmentObject(AvatarStore())
        }
    }

    return PreviewWrapper()
}
