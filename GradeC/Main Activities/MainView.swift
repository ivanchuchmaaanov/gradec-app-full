//
//  MainView.swift
//  GradeC
//
//  Created by Иван Чучманов on 22.01.2026.
//

import SwiftUI

struct MainView: View {
    
    
    @State private var openCalc = false
    @State private var gradeList: [String] = ["90", "85", "44"]
    @State private var goToMathGrades = false
    @State private var goToEnglishGrades = false
    @State private var goToBiology = false
    @State private var goToGeogrpahy = false
    @State private var goalProgress = 0.72
    @State private var openProfile: Bool = false
    @State private var notifications: Bool = true
    @State private var backUpToIcloud: Bool = false
    @State private var goToCourseView: Bool = false
    @ObservedObject private var dataShare: SharedData = SharedData()
    @StateObject private var courseVM = CoursesViewModel()
    let colors: [Color] = [.red, .blue, .green, .orange, .purple, .pink]
    @State private var fullName: String = "Student"
    @State private var openGradeListView: Bool = false
    @State private var openNotificationsView: Bool = false

    
    var body: some View {
        NavigationStack{
            ScrollView{
                VStack(spacing: 0){
                    
                    VStack(spacing: 0){
                        HStack{
                            Button{
                                
                            } label : {
                                ZStack{
                                    Image(systemName: "")
                                        .resizable()
                                        .frame(width: 15, height: 15)
                                }
                                .frame(width: 35, height: 35)
                            }
                            
                            Spacer()
                            
                            Text("Dashboard")
                                .font(Font.custom("Inter", size: 20))
                                .bold()
                            
                            Spacer()

                            Button{
                                openNotificationsView = true
                            } label : {
                                ZStack{
 
                                    Image(systemName: "bell")
                                }
                                .frame(width: 35, height: 35)
                            }
                            .navigationDestination(isPresented: $openNotificationsView){
                                NotificationsView()
                            }
                            .buttonStyle(.glass)
                        }
                        .padding(.horizontal, 20)
                        .foregroundColor(dataShare.textColor)
                        

                        VStack(spacing: 0){
                            HStack(spacing: 0){
                                Text("CUMULATIVE GPA")
                                    .foregroundColor(dataShare.milkyHoney.opacity(0.5))
                                    .font(Font.custom("Inter", size: 16))
                                    .bold()
                                    .kerning(1)
                            }
                            .padding(.top, 20)
                            .padding(.bottom, 5)
                            .offset(y: 15)
                            
                            HStack(spacing: 0){
                                Text("3.85")
                                    .font(Font.custom("Inter", size: 80)).bold()
                                    .foregroundStyle(.orange)
                                    .bold()
                                    .shadow(color: dataShare.orange, radius: 20)
                                 
                            }
                            
                            HStack{
                                Image(systemName: "chart.line.uptrend.xyaxis")
                                    .bold()
                                
                                Text("+0.15 this semester")
                                    .font(Font.custom("Viga-regular", size: 16))
                            }
                            .foregroundColor(dataShare.matchaCream)
                            .frame(width: 200, height: 30)
                            .background(dataShare.matchaCream.opacity(0.1))
                            .cornerRadius(15)
                            .shadow(color: dataShare.matchaCream, radius: 15)
                            .overlay(
                                RoundedRectangle(cornerRadius: 15)
                                    .stroke(dataShare.matchaCream, lineWidth: 0.3)
                            )
                           
                            Spacer()
                        }
                        .frame(maxWidth: .infinity)
                        .frame(height: 222)
                        .background(.black.opacity(0.6))
                        .background(.ultraThinMaterial)
                        .overlay(
                            RoundedRectangle(cornerRadius: 40)
                                .stroke(.gray, lineWidth: 0.6)
                        )
                        .cornerRadius(40)
                        .padding(.horizontal, 40)
                        .shadow(radius: 15)
                        .offset(y: 30)
                        
                    }
                   
                    
                    
                    HStack(spacing: 0){
                        
                        VStack(spacing: 0){
                            HStack{
                                Text("Current Courses")
                                    .font(Font.custom("Inter", size: 24))
                                    .bold()
                                    .foregroundColor(dataShare.textColor)
                                
                                Spacer()
                                
                                Button{
                                    openGradeListView = true
                                } label : {
                                    Text("View All")
                                        .font(Font.custom("Inter", size: 14))
                                        .bold()
                                        .offset(y: 5)
                                        .foregroundColor(dataShare.orange)
                                }
                                .navigationDestination(isPresented: $openGradeListView){
                                    CoursesView()
                                }
                            }
                        }
                        .padding(.top, 25)
                        
                        
                        Spacer()
                    }
                    .padding(.top, 50)
                    .padding(.horizontal, 30)
                    
                    VStack{
                        VStack(spacing: 10) {

                            // Два верхних горизонтальных
                            HStack(spacing: 10) {
                                ForEach(Array(courseVM.courses.prefix(2).enumerated()), id: \.element.id) { index, course in
                                    
                                    NavigationLink(destination: GradeListView(selectedCourse: course.name, selectedCourseID: course.id ?? "", data: [(Date(), 3.4), (Date(), 3.2)])){
                                        mainViewCourseTab(
                                            data: dataShare,
                                            courseName: course.name,
                                            courseCredits: "\(course.credit, default: "%.1f")",
                                            gradeProgress: "",
                                            imageName: index == 0 ? "pencil" : "book",
                                            color: index == 0 ? dataShare.orange : dataShare.secondOrange
                                        )
                                    }
                                }
                            }

                            // Третий курс снизу
                            if courseVM.courses.indices.contains(2) {
                                let course = courseVM.courses[2]

                                NavigationLink(destination: GradeListView(selectedCourse: course.name, selectedCourseID: course.id ?? "", data: [(Date(), 3.4), (Date(), 3.2)])) {
                                    mainViewCourseTabHorizontal(
                                        data: dataShare,
                                        courseName: course.name,
                                        courseCredits: "\(course.credit, default: "%.1f")",
                                        gradeProgress: "",
                                        imageName: "graduationcap",
                                        color: dataShare.orange
                                    )
                                }
                            }

                        }
                        .padding(.horizontal, 20)
                        .onAppear {
                            courseVM.fetchCourses()
                        }
                        .onDisappear {
                            courseVM.stopListening()
                        }
                        .offset(y: 60)
                        
                        Spacer()
                    }
                    .frame(maxHeight: 200)
                    .padding(.top, 5)
                    .padding(.horizontal, 20)
                    
                    
                }
               
                Spacer()
                
            }
            .frame(maxWidth: .infinity)
            .background(Image("bg").resizable().scaledToFill().ignoresSafeArea())
            .safeAreaInset(edge: .bottom){
                Color.clear
                    .frame(height: 0)
            }
            .scrollIndicators(.hidden)
        }
    }
}

#Preview {
    MainView()
}
