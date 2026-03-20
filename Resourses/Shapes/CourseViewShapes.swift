//
//  CourseViewShapes.swift
//  GradeC
//
//  Created by Иван Чучманов on 12.03.2026.
//

import SwiftUI
import Combine


struct courseCard : View {
    @ObservedObject var data = SharedData()
    @State var imageName: String = ""
    @State var courseName: String = ""
    @State var courseDescription: String = ""
    @State var courseProgress: Double = 0.00
    @State var courseID: String = ""
    
    @State private var courseGrade: String = "92.5"
    @State private var courseGradeLetter: String = "A"
    @State private var openChangeCourseInformation: Bool = false
    @State private var courseCreditsChange: String = ""
    
    var body: some View {

        VStack{
            
            HStack{
                
                ZStack{
                    
                    Rectangle()
                        .fill(data.orange.opacity(0.08))
                        .frame(width: 40, height: 40)
                        .cornerRadius(10)
                        .overlay(
                            RoundedRectangle(cornerRadius: 10)
                                .stroke(data.orange, lineWidth: 0.5)
                        )
                        .shadow(color: data.orange, radius: 15)
                    
                    Image(systemName: imageName)
                        .foregroundColor(data.orange)
                        .frame(width: 25, height: 25)
                        .bold()
                }
                
                Spacer()
                
                Menu{
                    
                    Button{
                        openChangeCourseInformation = true
                    } label : {
                        Label("Edit Course", systemImage: "pencil")
                    }
                    
                    Button{
                        
                    } label: {
                        Label("Complete", systemImage: "checkmark.circle")
                    }
                    
                    Button{
                        Task{
                            do{
                                try await deleteCourse(courseID: courseID)
                            } catch {
                                print(error.localizedDescription)
                            }
                        }
                    } label : {
                        Label("Delete", systemImage: "trash")
                    }
                    .tint(.red)
                    
                    
                } label : {
                    
                    Image(systemName: "ellipsis.circle")
                        .resizable()
                        .frame(width: 23, height: 23)
                        .foregroundColor(.gray)
                        .bold()
                }
                .sheet(isPresented: $openChangeCourseInformation){
                    
                    VStack{
                        
                        Text("Edit Course Information")
                            .foregroundColor(data.textColor)
                            .font(Font.custom("Inter", size: 18))
                            .bold()
                        
                        Spacer()
                        
                        customtextField(text: $courseName, title: "COURSE NAME", imageName: "")
                        
                        customtextField(text: $courseCreditsChange, title: "COURSE CREDITS", imageName: "")
                
                        Spacer()
                        
                        Button{
                            Task{
                                do{
                                    try await editCourseInformation(courseID: courseID, courseName: courseName, courseCredits: courseCreditsChange)
                                } catch {
                                    print(error.localizedDescription)
                                }
                            }
                        } label : {
                            
                            HStack{
                                
                                Text("Change Information")
                                    .foregroundColor(.white)
                                    .font(Font.custom("Inter", size: 16))
                            }
                            .frame(width: 318, height: 45)
                            .cornerRadius(9999)
                            .background(data.orange.opacity(0.08))
                            .overlay(
                                RoundedRectangle(cornerRadius: 9999)
                                    .stroke(data.orange, lineWidth: 0.5)
                            )
                            .shadow(color: data.orange, radius: 15)
                        }
                        .padding(.bottom, 30)
                    }
                    .frame(maxWidth: .infinity)
                    .background(Color(.sRGB, red: 27/255, green: 27/255, blue: 27/255))
                }
            }
            .padding(.top, 20)
            .padding(.horizontal, 20)
            
            Spacer()
            
            HStack{
                
                Text(courseName)
                    .foregroundColor(data.textColor)
                    .font(Font.custom("Inter", size: 14))
                    .bold()
                
                Spacer()
            }
            .padding(.horizontal, 20)
            .offset(y: 10)
            
            HStack{
                
                Text(courseDescription)
                    .foregroundColor(data.milkyHoney)
                    .font(Font.custom("Inter", size: 10))
                
                Spacer()
            }
            .padding(.horizontal, 20)
            .offset(y: 10)
            
            HStack{
                
                Text("Grade: \(courseGrade)")
                    .foregroundColor(data.textColor)
                    .font(Font.custom("Inter", size: 12))
                    .bold()
                
                Spacer()
                
                Text("\(courseGradeLetter) GRADE")
                    .font(Font.custom("Inter", size: 14))
                    .bold()
                    .foregroundColor(data.orange)
            }
            .padding(.horizontal, 20)
            .padding(.top, 15)
            
            ProgressView(value: courseProgress)
                .padding(.horizontal, 20)
                .padding(.bottom, 10)
            
            NavigationLink(destination: GradeListView(selectedCourse: courseName, selectedCourseID: courseID, data: [(Date(), 3.4), (Date(), 3.2)])) {

                    HStack{
                        
                        Text("View Details")
                            .font(Font.custom("Inter", size: 14))
                            .bold()
                        
                        Image(systemName: "arrow.right")
                            .bold()
                    }
                    .frame(width: 260, height: 40)
                    .background(.black.opacity(0.6))
                    .cornerRadius(15)
                .foregroundColor(data.textColor)
                .padding(.horizontal, 20)
                .padding(.bottom, 20)
            }
        }
        .frame(width: 318, height: 220)
        .background(data.customGray)
        .cornerRadius(32)
        .overlay(
            RoundedRectangle(cornerRadius: 32)
                .stroke(.gray.opacity(0.8), lineWidth: 0.5)
        )
        .padding(.top, 8)
    }
}
