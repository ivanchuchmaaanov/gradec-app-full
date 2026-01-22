//
//  ProfileView.swift
//  GradeC
//
//  Created by Иван Чучманов on 22.01.2026.
//

import SwiftUI

struct ProfileView: View {
    
    @State var subscriptionStatus: String = "Premium 👑"
    @State private var goToProfileSettins = false
    @State private var firstName = "Ivan"
    @State private var lastName = "Chuchmanov"
    @EnvironmentObject private var avatarStore: AvatarStore
    
    @State private var goToChangeEducationLevel = false
    @State private var goToChangeGradingScale = false
    @State private var gotoChangeAcademicYear = false
    @State private var goToChangeGoal = false
    @State private var gotoGeneratePDF = false
    
    @State private var selectedEducationLevel: String? = "High School"
    @State private var selectedAcademicYear: Int = 9

    @State private var selectedSystem: GradingSystem = GradingSystem.standard
    
    @ObservedObject var data: SharedData
    @State private var gradeGoal: String = "4.2"
    @Binding var notificationState: Bool
    @Binding var backUpToIcloud: Bool
  
    
    var body: some View {
        NavigationStack{
            ScrollView{
                VStack(spacing: 0){
                    HStack(spacing: 0){
                        Text("Profile")
                            .foregroundColor(.white)
                            .font(Font.custom("Viga-Regular", size: 34))
                            .padding(.leading, 25)
                            .padding(.top, 10)
                        
                        Spacer()
                    }
                    
                    
                    Button{
                        goToProfileSettins = true
                    }label: {
                        
                        HStack(spacing: 0){
                            ZStack{
                                Circle()
                                    .frame(maxWidth: 80, maxHeight: 80)
                                    .foregroundStyle(LinearGradient(colors: [.purple, .pink], startPoint: .topLeading, endPoint: .bottomTrailing))
                                    .padding(.leading, 25)
                                
                                
                                if let uiImage = avatarStore.image {
                                    Image(uiImage: uiImage)
                                        .resizable()
                                        .scaledToFill()
                                        .frame(maxWidth: 75,
                                               maxHeight: 75)
                                        .clipShape(Circle())
                                        .padding(.leading, 25)
                                } else {
                                    Image("ProfileImage")
                                        .resizable()
                                        .scaledToFill()
                                        .frame(maxWidth: 75,
                                               maxHeight: 75)
                                        .clipShape(Circle())
                                        .padding(.leading, 25)
                                    
                                }
                                
                                
                            }
                            
                            VStack(spacing: 0){
                                HStack{
                                    Text(subscriptionStatus)
                                        .foregroundColor(.white.opacity(0.5))
                                        .font(Font.custom("Ubuntu-regular", size: 14))
                                    
                                    Spacer()
                                }
                                
                                HStack{
                                    Text("\(firstName) \(lastName)")
                                        .foregroundColor(.white)
                                        .font(Font.custom("Oswald", size: 20))
                                    
                                    Spacer()
                                }
                            }
                            .padding(.leading, 25)
                            
                            Image(systemName: "arrow.right")
                                .foregroundColor(.white)
                                .padding(.trailing, 25)
                            
                        }
                    }
                    .frame(maxWidth: .infinity, idealHeight: 120)
                    .background(Color(.sRGB, red:  20/255, green: 20/255, blue: 20/255).opacity(0.70))
                    .cornerRadius(25)
                    .padding(.horizontal, 35)
                    .padding(.top, 40)
                    .navigationDestination(isPresented: $goToProfileSettins){
                        ProfileSettings(userN: $firstName, userS: $lastName)
                    }
                    
                    
                    
                    HStack{
                        Text("Personal info")
                            .foregroundColor(.white)
                            .font(Font.custom("Oswald", size: 24))
                            .padding(.leading, 25)
                            .padding(.top, 50)
                        
                        Spacer()
                    }
                    
                    
                    VStack{
                        Button{
                            goToChangeEducationLevel = true
                        } label : {
                            HStack{
                                Text("Education Level")
                                    .foregroundColor(.white.opacity(0.9))
                                    .padding(EdgeInsets(top: 20, leading: 20, bottom: 0, trailing: 0))
                                    .font(Font.custom("Viga-Regular", size: 16))
                                
                                Spacer()
                                
                                Text("\(String(selectedEducationLevel!))")
                                    .foregroundColor(.white.opacity(0.7))
                                    .font(Font.custom("Viga-Regular", size: 16))
                                    .padding(.top, 20)
                                
                                Image(systemName: "pencil")
                                    .foregroundColor(.white.opacity(0.7))
                                    .padding(.top, 17)
                                    .padding(.trailing, 20)
                            }
                        }
                        .navigationDestination(isPresented: $goToChangeEducationLevel){
                            EducationLevel(selectedID: $selectedEducationLevel)
                        }
                        
                        Divider()
                            .foregroundColor(.white)
                            .padding(.horizontal, 10)
                        
                        Button{
                            goToChangeGradingScale = true
                        } label : {
                            HStack{
                                Text("Grading System")
                                    .foregroundColor(.white.opacity(0.9))
                                    .font(Font.custom("Viga-Regular", size: 16))
                                    .padding(EdgeInsets(top: 10, leading: 20, bottom: 0, trailing: 0))
                                
                                Spacer()
                                
                                Text("\(selectedSystemTitle)")
                                    .foregroundColor(.white.opacity(0.7))
                                    .font(Font.custom("Viga-Regular", size: 16))
                                    .padding(.top, 10)
                                
                                Image(systemName: "pencil")
                                    .foregroundColor(.white.opacity(0.7))
                                    .padding(.top, 10)
                                    .padding(.trailing, 20)
                            }
                        }
                        .navigationDestination(isPresented: $goToChangeGradingScale){
                            GradingScale(selectedSystem: $selectedSystem)
                        }
                        
                        var selectedSystemTitle: String {
                               switch selectedSystem {
                               case GradingSystem.standard: return "Standard US (A-F)"
                               case GradingSystem.plusMinus: return "Plus / Minus"
                               case GradingSystem.percentage: return "Percentage only"
                               case .gpa4: return "GPA 4.0 Scale"
                               case GradingSystem.custom: return "Custom"
                               }
                           }
                        
                        
                        Divider()
                            .padding(.horizontal, 10)
                        
                        Button{
                            gotoChangeAcademicYear = true
                        } label: {
                            
                            HStack{
                                Text("Academic year")
                                    .foregroundColor(.white.opacity(0.9))
                                    .font(Font.custom("Viga-Regular", size: 16))
                                    .padding(EdgeInsets(top: 10, leading: 20, bottom: 20, trailing: 0))
                                
                                Spacer()
                                
                                
                                Text("\(selectedAcademicYear)th Grade")
                                    .padding(EdgeInsets(top: 5, leading: 0, bottom: 15, trailing: 5))
                                    .foregroundColor(.white.opacity(0.7))
                                    .font(Font.custom("Viga-Regular", size: 16))
                                
                                Image(systemName: "pencil")
                                    .foregroundColor(.white.opacity(0.7))
                                    .padding(EdgeInsets(top: 5, leading: 0, bottom: 15, trailing: 20))
                            }
                        }
                        .navigationDestination(isPresented: $gotoChangeAcademicYear){
                            AcademicYear(selectedValue: $selectedAcademicYear)
                        }
            
                    
                    }
                    .frame(maxWidth: .infinity, idealHeight: 165)
                    .background(Color(.sRGB, red:  20/255, green: 20/255, blue: 20/255).opacity(0.70))
                    .cornerRadius(25)
                    .padding(.horizontal, 35)
                    .padding(.top, 10)
                    
                    

                    VStack{
                        HStack{
                            Text("My goal grade")
                                .foregroundColor(.white)
                                .font(Font.custom("Viga-Regular", size: 16))
                                .padding(.leading, 20)
                                
                            Spacer()
                        }
                        .layoutPriority(2)
                            
                        HStack{
                            Text("\(data.goalGrade)")
                                .font(Font.custom("Viga-regular", size: 40).bold())
                                .padding(.leading, 20)
                                .foregroundStyle(LinearGradient(colors: [.mint, .green], startPoint: .topLeading, endPoint: .bottomTrailing))
                                
                            Spacer()
                                
                            Button{
                                goToChangeGoal = true
                            } label : {
                                Text("Change")
                                    .foregroundColor(.white)
            
                            }
                            .padding(5)
                            .glassEffect()
                            .padding(.trailing, 20)
                            .navigationDestination(isPresented: $goToChangeGoal){
                                Goal(gradeGoal: $gradeGoal)
                            }
                        }
                        .layoutPriority(1)
                    }
                    .frame(maxWidth: .infinity, idealHeight: 100)
                    .background(Color(.sRGB, red: 20/255, green: 20/255, blue: 20/255).opacity(0.7))
                    .cornerRadius(25)
                    .padding(EdgeInsets(top: 20, leading: 35, bottom: 20, trailing: 35))
                        

                    HStack{
                        Text("Settings")
                            .foregroundColor(.white)
                            .font(Font.custom("Oswald", size: 24))
                            .padding(.leading, 25)
                           
                        
                        Spacer()
                    }
                    .padding(.top, 50)
                    
                    VStack{
                        HStack{
                            Text("Notifications")
                                .foregroundColor(.white.opacity(0.8))
                                .font(Font.custom("Viga-Regular", size: 16))
                                .padding(.leading, 20)
                                
                            
                            Spacer()
                            
                            Toggle("", isOn: $notificationState)
                                .padding(.trailing, 20)
                        }
                        .padding(.vertical, 10)
                        .padding(.top, 10)
                        
                        Divider()
                            .padding(.horizontal, 10)
                        
                        
                        HStack{
                            Text("Back up to iCloud")
                                .foregroundColor(.white)
                                .font(Font.custom("Viga-regular", size: 16))
                                .padding(.leading, 20)
                            
                            Spacer()
                            
                            Toggle("", isOn: $backUpToIcloud)
                                .padding(.trailing, 20)
                        }
                        .padding(.vertical, 10)
                        .padding(.bottom, 10)
                        
                        
                    }
                    .frame(maxHeight: 200)
                    .background(Color(.sRGB, red: 20/255, green: 20/255, blue: 20/255, opacity: 0.7))
                    .cornerRadius(25)
                    .padding(.horizontal, 35)
                    .padding(.top, 10)
                    
                    
                    HStack(spacing: 0){
                        Text("Grade weight")
                            .foregroundColor(.white)
                            .font(Font.custom("Oswald", size: 24))
                            .padding(.leading, 25)
                            .padding(.top, 50)
                        
                        Spacer()
                    }
                    
                    HStack{
                        Text("How much this grade affects the final score")
                            .font(Font.custom("Viga-regular", size: 16))
                            .foregroundColor(.white.opacity(0.3))
                            .padding(.trailing, 20)
                    }
                    
                    VStack(spacing: 0){
                        
                        WorkSettingsItem(gradeWeight: $data.testWeight, data: SharedData(), workName: "Test", weight: "1.4")
                        
                        Divider()
                            .padding(.horizontal, 10)
                        
                        WorkSettingsItem(gradeWeight: $data.homeWorkWeight,
                                         data: SharedData(), workName: "Homework",
                                         weight: "1.2" )
                        
                        Divider()
                            .padding(.horizontal, 10)
                        
                        WorkSettingsItem(gradeWeight: $data.classWorkWeight,
                                         data: SharedData(), workName: "Classwork",
                                         weight: "1.05" )
                        
                        Divider()
                            .padding(.horizontal, 10)
                        
                        WorkSettingsItem(gradeWeight: $data.projectWeight,
                                         data: SharedData(), workName: "Project",
                                         weight: "1.1" )
                        
                        Divider()
                            .padding(.horizontal, 10)
                        
                        WorkSettingsItem(gradeWeight: $data.quzzesWeight, data: SharedData(), workName: "Quizzes", weight: data.quzzesWeight)
                        
                        Divider()
                            .padding(.horizontal, 10)
                        
                        WorkSettingsItem(gradeWeight: $data.finalExamWeight, data: SharedData(), workName: "Final Exam", weight: data.finalExamWeight)
                        
                        Divider()
                            .padding(.horizontal, 10)
                        
                        WorkSettingsItem(gradeWeight: $data.participationWeight, data: SharedData(), workName: "Participation", weight: data.participationWeight)
                        
                        Divider()
                            .padding(.horizontal, 10)
                        
                        WorkSettingsItem(gradeWeight: $data.labsWEight, data: SharedData(), workName: "Labs", weight: data.labsWEight)
                            .padding(.bottom, 10)
                        
                      
                        Spacer()
                    }
                    .frame(maxWidth: .infinity, idealHeight: 420)
                    .background(Color(.sRGB, red: 20/255, green: 20/255, blue: 20/255).opacity(0.7))
                    .cornerRadius(30)
                    .padding(.horizontal, 30)
                    .padding(.top, 10)
                    
                    
                    HStack{
                        Text("Export statistic")
                            .foregroundColor(.white)
                            .font(Font.custom("Oswald", size: 24))
                            .padding(.leading, 25)
                           
                        Spacer()
                    }
                    .padding(.top, 50)
                    
                    Button{
                        gotoGeneratePDF = true
                    } label : {
                        Text("More info")
                            .foregroundColor(.white)
                            .font(Font.custom("Oswald", size: 16))
                    }
                    .padding(.vertical, 5)
                    .frame(maxWidth: .infinity, maxHeight: 90)
                    .glassEffect()
                    .padding(.top, 10)
                    .padding(.bottom, 50)
                    .padding(.horizontal, 35)
                    .navigationDestination(isPresented: $gotoGeneratePDF){
                        GeneratePDF()
                    }
                    
                    
                    Spacer()
                }
            }
            .frame(maxWidth: .infinity)
            .background(Image("bg"))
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
