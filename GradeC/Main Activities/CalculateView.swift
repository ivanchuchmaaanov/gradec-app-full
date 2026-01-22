//
//  SettingsView.swift
//  GradeC
//
//  Created by Иван Чучманов on 22.01.2026.
//

import SwiftUI

struct CalculateView: View {
    
    @State private var courseName = ""
    @State private var grade = ""
    @State private var credits = ""
    @State private var selectedID: String? = nil
    
    @ObservedObject var data: SharedData
    
    var body: some View {
        
        ScrollView{
            VStack(spacing: 0){
                HStack(spacing: 0){
                    Spacer()
                    
                    HStack(spacing: 0){
                        VStack(spacing: 0){
                            Text("GPA Calc")
                                .foregroundColor(.white)
                                .font(Font.custom("Viga-Regular", size: 48))
                                .bold()
                                .padding(.leading, 15)
                            
                            Text("Find out your GPA")
                                .font(Font.custom("Viga-Regular", size: 16))
                                .padding(.leading, 0)
                                .offset(x: -20, y: -0)
                                .opacity(0.7)
                        }
                        
                        
                        Spacer()
                    }
                    .foregroundColor(.white)
                    .padding(EdgeInsets(top: 10, leading: 0, bottom: 10, trailing: 72))
                    
                }
                .frame(maxWidth: .infinity, maxHeight: 120)
                .cornerRadius(20)
                .ignoresSafeArea()
                
                
                
                
                
                TextField("Course name", text: $courseName)
                    .padding(30)
                    .frame(maxHeight: 60)
                    .glassEffect()
                    .padding(EdgeInsets(top: 40, leading: 25, bottom: 5, trailing: 25))
                    .font(Font.custom("Ubuntu-Regular", size: 20))

                
                TextField("Enter your grade, %", text: $grade)
                    .padding(30)
                    .frame(maxHeight: 60)
                    .glassEffect()
                    .padding(EdgeInsets(top: 15, leading: 25, bottom: 5, trailing: 25))
                    .font(Font.custom("Ubuntu-Regular", size: 20))
                
                
                HStack(spacing: 0){
                    Text("Course List:")
                        .font(Font.custom("Oswald", size: 24))
                        .foregroundColor(.white)
                        .padding(.leading, 20)
                        .padding(.top, 45)
                    
                    Spacer()
                }
                
                
                Grid{
                    GridRow{
                        gridItem(title: "math", text: $courseName)
                        gridItem(title: "bio", text: $courseName)
                        gridItem(title: "ict", text: $courseName)
                        gridItem(title: "sci", text: $courseName)
                    }
                    
                    GridRow{
                        gridItem(title: "his", text: $courseName)
                        gridItem(title: "PE", text: $courseName)
                        gridItem(title: "math", text: $courseName)
                        gridItem(title: "math", text: $courseName)
                    }
                }
                .foregroundColor(.white)
                .font(Font.custom("Ubuntu-Regular", size: 18))
                .padding(.top, 15)
                
                
                HStack(spacing: 0){
                    Text("Kind of the work:")
                        .foregroundColor(.white)
                        .font(Font.custom("Oswald", size: 24))
                        .padding(EdgeInsets(top: 45, leading: 20, bottom: 0, trailing: 0))
                    
                    Spacer()
                }
                
                Grid{
                    GridRow{
                        typeOfWorkItem(id: "homework", selectedID: $selectedID, typeOfwork: "Homework", imageName: "house.fill", startColot: .red, endColor: .orange, gradeWeight: $data.homeWorkWeight)
                        
                        typeOfWorkItem(id: "test", selectedID: $selectedID, typeOfwork: "Test", imageName: "book.fill", startColot: .green, endColor: .mint, gradeWeight: $data.testWeight)
                    }
                    
                    GridRow{
                        typeOfWorkItem(id: "Project", selectedID: $selectedID, typeOfwork: "Project", imageName: "message.fill", startColot: .blue, endColor: .mint, gradeWeight: $data.projectWeight)
                        
                        typeOfWorkItem(id: "klasswork", selectedID: $selectedID, typeOfwork: "Classwork", imageName: "pencil.circle.fill", startColot: .purple, endColor: .pink, gradeWeight: $data.classWorkWeight)
                    }
                    .padding(.top, 5)
                    
                }
                .foregroundColor(.white)
                .font(Font.custom("Ubuntu-Regular", size: 18))
                .padding(.top, 15)
                
                
                HStack(spacing: 0){
                    Text("Class Credits")
                        .foregroundColor(.white)
                        .font(Font.custom("Oswald", size: 24))
                        .padding(EdgeInsets(top: 45, leading: 20, bottom: 0, trailing: 0))
                    Spacer()
                }
                
                TextField("3.0", text: $credits)
                    .padding(30)
                    .frame(maxHeight: 40)
                    .glassEffect()
                    .padding(EdgeInsets(top: 15, leading: 25, bottom: 5, trailing: 25))
                    .font(Font.custom("Ubuntu-Regular", size: 18))
                
                
                HStack(spacing: 0){
                    Text("Your grade")
                        .font(Font.custom("Oswald", size: 24))
                        .foregroundColor(.white)
                        .padding(.leading, 25)
                    
                    Spacer()
                }
                .padding(.top, 45)
                
                Text("4.2 - A")
                    .font(Font.custom("ubuntu-bold", size: 60))
                    .foregroundStyle(LinearGradient(colors: [.green, .mint], startPoint: .topLeading, endPoint: .bottomTrailing))
                
                Button("Calculate GPA"){
                    
                }
                .padding(.top, 30)
                .foregroundColor(.white)
                .font(Font.custom("Oswald", size: 18))
                .buttonStyle(.glassProminent)
                
                Button("Add grade to course"){
                }
                .padding(.top, 10)
                .foregroundColor(.white)
                .font(Font.custom("Oswald", size: 18))
                .buttonStyle(.glass)
                .padding(.bottom, 50)
                
                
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

#Preview {
    CalculateView(data: SharedData())
}
