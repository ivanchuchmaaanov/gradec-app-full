//
//  SettingsView.swift
//  GradeC
//
//  Created by Иван Чучманов on 22.01.2026.
//

import SwiftUI

struct CalculateView: View {
    @ObservedObject var data: SharedData
    @State var courseName: String = ""
    @State private var courseGrade: String = "B"
    @State private var GPA: String = "92"
    @State private var gradePercentage: String = ""
    @State private var assignmentWeight: String = ""
    @State private var addGrade: Bool = false
    @State private var typeOfWork: String = ""
    @State private var workName: String = ""
    @State private var workWeight: String = ""
    
    @State private var typesOfWorks: [String] = [
        "Classwork", "Homework", "Exam", "Quiz", "Test", "Project", "Essay", "Presentation", "Participation"
    ]
    
    @StateObject private var courseVM = CoursesViewModel()
    
    var body: some View {
        
        ScrollView{
            
            VStack{
                
                Text("Add Assignment")
                    .foregroundColor(data.textColor)
                    .font(Font.custom("Inter", size: 18))
                    .bold()
                
                Text("CURRENT GRADE")
                    .foregroundColor(data.milkyHoney)
                    .font(Font.custom("Inter", size: 13))
                    .padding(.top, 35)
                    .kerning(4)
                
                ZStack{
                    
                    Text("%")
                        .foregroundColor(data.orange)
                        .font(Font.custom("Inter", size: 40))
                        .bold()
                        .offset(x: 65, y: 15)
                    
                    Text(GPA)
                        .foregroundColor(data.orange)
                        .shadow(color: data.orange, radius: 15)
                        .font(Font.custom("Inter", size: 80))
                        .bold()
                }
                .offset(x: -12)
                
                Menu{
                    
                    ForEach(courseVM.courses){ course in
                        
                        Button(course.name){
                            courseName = course.name
                        }
                    }
                } label : {
                    
                    ZStack{
                        
                        TextField("", text: $courseName)
                            .padding()
                            .padding(.leading, -125)
                            .frame(width: 318)
                            .glassEffect()
                            .padding(.horizontal, 30)
                            .foregroundColor(data.textColor)
                            .font(Font.custom("Inter", size: 14))
                            .bold()
                            .disabled(true)
                        
                        Text("COURSE NAME")
                            .background(Color(.sRGB, red: 27/255, green: 27/255, blue: 27/255))
                            .foregroundColor(data.milkyHoney)
                            .font(Font.custom("Inter", size: 11))
                            .offset(x: -93, y: -25)
                            .bold()
                        
                        Image(systemName: "graduationcap")
                            .resizable()
                            .frame(width: 18, height: 18)
                            .foregroundColor(data.milkyHoney)
                            .bold()
                            .offset(x: -130, y: 1)
                    }
                }
                .onAppear{
                    
                    courseVM.fetchCourses()
                }
                
                ZStack{
                    
                    TextField("", text: $assignmentWeight)
                        .padding()
                        .padding(.leading, 35)
                        .frame(width: 318)
                        .glassEffect()
                        .padding(.horizontal, 30)
                        .foregroundColor(data.textColor)
                        .font(Font.custom("Inter", size: 14))
                        .bold()
                    
                    Text("ASSIGNMENT WEIGHT")
                        .background(Color(.sRGB, red: 27/255, green: 27/255, blue: 27/255))
                        .foregroundColor(data.milkyHoney)
                        .font(Font.custom("Inter", size: 11))
                        .offset(x: -70, y: -25)
                        .bold()
                        .disabled(true)
                    
                    Image(systemName: "percent")
                        .resizable()
                        .frame(width: 16, height: 13)
                        .foregroundColor(data.milkyHoney)
                        .bold()
                        .offset(x: -130, y: 1)
                }
                .padding(.top, 20)
                    
                
                buttonsGrid(text: $assignmentWeight)
                    .padding(.top, 15)
                
                Spacer()
                
                Button("Add To GPA"){
                    
                    if Double(assignmentWeight) ?? 0 <= 100 && Double(assignmentWeight) ?? 0 > 0 {
                        
                        addGrade = true
                    }
                }
                .frame(width: 318, height: 64)
                .background(data.orange)
                .cornerRadius(9999)
                .shadow(color: data.orange, radius: 15)
                .foregroundColor(.black)
                .font(Font.custom("Inter", size: 18))
                .bold()
                .padding(.top, 25)
                .padding(.bottom, 100)
                .sheet(isPresented: $addGrade){
                    
                    VStack{
                        
                        Text("Adding Assignment")
                            .foregroundColor(data.textColor)
                            .font(Font.custom("Inter", size: 16))
                            .bold()
                            .padding(.top, 30)
                        
                        Menu{
                            
                            ForEach(typesOfWorks, id: \.self) { type in
                                
                                Button(type){
                                    
                                    typeOfWork = type
                                }
                            }
                        } label : {
                            
                            customtextField(text: $typeOfWork, title: "TYPE OF WORK", imageName: "questionmark.folder")
                                .padding(.top, 40)
                                .disabled(true)
                        }
                        
                        customtextField(text: $workName, title: "WORK NAME", imageName: "character.textbox")
                            .padding(.top, 20)
                        
                        customtextField(text: $workWeight, title: "ASSIGNMET WEIGHT", imageName: "scalemass")
                            .padding(.top, 20)
                        
                        Button("Add Assignment"){
                            
                            Task{
                                
                                do{
                                    try await addNewTypeOfWork(workName: workName, courseName: courseName, score: assignmentWeight, maxScore: "", typeOfWork, workWeight)
                                    
                                    print("Grade added successful")
                                } catch {
                                    print(error.localizedDescription)
                                }
                            }
                        }
                        .frame(width: 318, height: 60)
                        .background(data.orange)
                        .foregroundColor(.black)
                        .font(Font.custom("Inter", size: 14))
                        .bold()
                        .cornerRadius(9999)
                        .shadow(color: data.orange, radius: 20)
                        .padding(.top, 25)
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .background(Color(.sRGB, red: 27/255, green: 27/255, blue: 27/255))
                    .padding(.bottom, 45)
                    .ignoresSafeArea()
                }
            }
            .frame(maxWidth: .infinity)
            .padding(.top, 75)
        }
        .ignoresSafeArea()
        .scrollIndicators(.hidden)
        .background(Color(.sRGB, red: 27/255, green: 27/255, blue: 27/255))
    }
}

#Preview {
    CalculateView(data: SharedData())
}
