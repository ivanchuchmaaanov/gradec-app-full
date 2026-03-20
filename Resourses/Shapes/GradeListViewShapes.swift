//
//  GradeListViewShapes.swift
//  GradeC
//
//  Created by Иван Чучманов on 07.03.2026.
//

import SwiftUI
import Combine

struct curentGradeStack : View {
    
    @ObservedObject var data: SharedData
    @State var currentGrade: String = "94"
    @State var gradeLetter: String = "A"
    
    var body: some View {
        VStack{
            
            VStack{
                
                HStack{
                    
                    Text("CURRENT")
                        .font(Font.custom("Inter", size: 11))
                        .foregroundColor(data.milkyHoney)
                        .padding(.leading, 20)
                        .padding(.top, 30)
                        .bold()
                    
                    Spacer()
                }
                .offset(y: 2.5)
                
                HStack{
                    
                    Text("GRADE")
                        .font(Font.custom("Inter", size: 11))
                        .foregroundColor(data.milkyHoney)
                        .padding(.leading, 20)
                        .bold()
                    
                    Spacer()
                }
            }

            ZStack{
                
                HStack{
                    
                    Text("\(currentGrade)")
                        .font(Font.custom("Inter", size: 44))
                    
                    Text("%")
                        .font(Font.custom("Inter", size: 30))
                        .offset(x: -5, y: 5)
                    
                    Spacer()
                }
                .foregroundColor(data.orange)
                .padding(.horizontal, 20)
                .padding(.top, 10)
                .bold()
                
                HStack{
                    
                    Spacer()
                    
                    Text(gradeLetter)
                        .font(Font.custom("Inter", size: 100))
                        .bold()
                        .foregroundColor(.gray.opacity(0.1))
                        .offset(x: 10, y: 30)
                }
            }
        }
        .background(data.customGray)
        .frame(width: 151, height: 160)
        .cornerRadius(32)
        .overlay(
            RoundedRectangle(cornerRadius: 32)
                .stroke(.gray.opacity(0.8), lineWidth: 0.5)
        )
        .shadow(radius: 15)
    }
}


struct attendanceStack : View {
    
    @ObservedObject var data: SharedData
    @State var attendance: String = "98"
    
    var body: some View {
        
        VStack{
            
            HStack{
                
                Text("ATTENDANCE")
                    .foregroundColor(data.milkyHoney)
                    .font(Font.custom("Inter", size: 11))
                    .bold()
                    .padding(.leading, 20)
                
                Spacer()
            }
            .padding(.top, 25)
            
            Spacer()
            
            ZStack{
                
                HStack{
                    
                    Text(attendance)
                        .font(Font.custom("Inter", size: 44))
                    
                    Text("%")
                        .font(Font.custom("Inter", size: 30))
                        .offset(x: -5, y: 5)
                    
                    Spacer()
                }
                .foregroundColor(data.textColor)
                .padding(.horizontal, 20)
                .bold()
                .offset(y: 11)
                
                HStack{
                    
                    Spacer()
                    
                    Image(systemName: "person.badge.shield.checkmark")
                        .resizable()
                        .frame(width: 67, height: 67)
                        .foregroundColor(.gray.opacity(0.1))
                        .offset(y: 40)
                        
                }
            }
            .padding(.bottom, 30)
        }
        .background(data.customGray)
        .frame(width: 151, height: 160)
        .cornerRadius(32)
        .overlay(
            RoundedRectangle(cornerRadius: 32)
                .stroke(.gray.opacity(0.8), lineWidth: 0.5)
        )
        .shadow(radius: 15)
    }
}


struct nextExamStack : View {

    @ObservedObject var data: SharedData
    @State var examName: String = "Mechanics"
    @State var examDate: String = "Oct 24"
    @State var examTime: String = "10:00 AM"
    
    var body: some View {
        HStack{
            
            Rectangle()
                .fill(data.orange)
                .frame(width: 4, height: 172.5)
                .shadow(color: data.orange, radius: 10)
                
            Spacer()
            
            VStack{
                
                HStack{
                    
                    Text("NEXT EXAM")
                        .foregroundColor(data.milkyHoney)
                        .font(Font.custom("Inter", size: 11))
                    
                    Spacer()
                }
                .offset(x: 40)
                
                HStack{
                    
                    Text(examName)
                        .foregroundColor(data.textColor)
                        .font(Font.custom("Inter", size: 20))
                        .bold()
                    
                    Spacer()
                }
                .offset(x: 40)
                .padding(.top, 15)
                
                HStack{
                    
                    Image(systemName: "clock")
                        .resizable()
                        .foregroundColor(data.orange)
                        .frame(width: 13.4, height: 13.4)
                    
                    Text(examDate)
                        .foregroundColor(data.milkyHoney)
                    
                    Text(examTime)
                        .foregroundColor(data.milkyHoney)
                }
                .frame(width: 167, height: 32)
                .background(.black.opacity(0.2))
                .cornerRadius(9999)
                .font(Font.custom("Inter", size: 14))
                
            }
            
            ZStack{
                
                Rectangle()
                    .fill(data.orange.opacity(0.08))
                    .frame(width: 62, height: 64)
                    .cornerRadius(24)
                    .overlay(
                        RoundedRectangle(cornerRadius: 24)
                            .stroke(data.orange, lineWidth: 0.5)
                    )
                    .shadow(color: data.orange, radius: 15)
                
                Image(systemName: "document.badge.clock")
                    .resizable()
                    .foregroundColor(data.orange)
                    .frame(width: 25.5, height: 26.7)
                    .bold()
            }
            .offset(x: -20)
        }
        .frame(width: 318, height: 175)
        .background(data.customGray)
        .cornerRadius(32)
        .overlay(
            RoundedRectangle(cornerRadius: 32)
                .stroke(.gray.opacity(0.8), lineWidth: 0.5)
        )
        .shadow(radius: 15)
    }
}
