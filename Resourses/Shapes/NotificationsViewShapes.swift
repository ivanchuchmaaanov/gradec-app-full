//
//  NotificationsViewShapes.swift
//  GradeC
//
//  Created by Иван Чучманов on 19.03.2026.
//

import SwiftUI
import Combine
import Foundation


struct NotificationStack : View{
    @ObservedObject private var data = SharedData()
    @State var notificationTitle: String = ""
    @State var notificationType: String = ""
    @State var notificationDescription: String = ""
    @State var notificationDate: Date
    @State var checkState: Bool = false
    
    var body: some View {
        
        VStack{
            
            HStack{
                
                VStack{
                    ZStack{
                        
                        Circle()
                            .fill(notificationType == "deadline" ? Color(.sRGB, red: 50/255, green: 50/255, blue: 50/255) : Color(.sRGB, red: 157/255, green: 73/255, blue: 0/255))
                            .frame(width: 56, height: 56)
                        
                        Circle()
                            .fill(Color(.sRGB, red: 255/255, green: 145/255, blue: 94/255))
                            .frame(width: 12, height: 12)
                            .opacity(checkState ? 0 : 1)
                            .offset(x: 20, y: -22)
                        
                        Image(systemName: notificationType == "deadline" ? "alarm" : "medal")
                            .foregroundColor(notificationType == "deadline" ? Color(.sRGB, red: 255/255, green: 113/255, blue: 108/255) : Color(.sRGB, red: 255/255, green: 145/255, blue: 94/255))
                            .bold()
                    }
                    .padding(.leading, 20)
                    
                    Spacer()
                }
                
                VStack{
                    
                    HStack{
                        
                        Text(notificationTitle)
                            .foregroundColor(.white)
                            .font(Font.custom("Inter", size: 18))
                            .bold()
                        
                        Spacer()
                        
                        Text("2 MINS AGO")
                            .foregroundColor(data.orange)
                            .font(Font.custom("Inter", size: 10))
                            .kerning(1.4)
                            .offset(x: -20)
                    }
                    
                    HStack{
                        
                        Text(notificationDescription)
                            .foregroundColor(data.milkyHoney)
                            .font(Font.custom("Inter", size: 14))
                            .multilineTextAlignment(.leading)
                        
                        Spacer()
                    }
                    .padding(.trailing, 20)
                    
                    Spacer()
                }
                .padding(.leading, 10)
            }
            .padding(.top, 25)
            
            Spacer()
        }
        .frame(width: 318, height: 144)
        .background(!checkState ? data.customGray : .black.opacity(0.2))
        .cornerRadius(48)
        .overlay(
            RoundedRectangle(cornerRadius: 48)
                .stroke(!checkState ? data.orange.opacity(0.7) : .clear, lineWidth: 0.5)
        )
        .shadow(color: !checkState ? data.orange.opacity(0.2) : .black, radius: 15)
        .padding(.top, 23)
    }
}


struct weeklySummaryStack : View{
    @ObservedObject private var data = SharedData()
    @State private var progress: Double = 0.76
    
    var body: some View {
        
        ZStack{
            
            Circle()
                .fill(
                    RadialGradient(
                        gradient: Gradient(colors: [
                            data.orange.opacity(0.8),
                            data.orange.opacity(0.4),
                            .clear
                        ]),
                        center: .center,
                        startRadius: 0,
                        endRadius: 128
                    )
                )
                .frame(width: 300, height: 300)
                .offset(x: 125, y: -50)
                .opacity(0.5)
            
            VStack{
                
                HStack{
                    
                    Text("Weekly Summary")
                        .foregroundColor(.white)
                        .font(Font.custom("Inter", size: 24))
                        .bold()
                    
                    Spacer()
                }
                .padding(.horizontal, 25)
                
                HStack{
                    
                    Text("You've complited \(progress * 100, specifier: "%.1f") of your planned study sessions this week. Keep the momentum!")
                        .foregroundColor(data.milkyHoney)
                        .font(Font.custom("Inter", size: 14))
                        .multilineTextAlignment(.leading)
                    
                    Spacer()
                }
                .padding(.leading, 25)
                .padding(.top, 5)
                
                HStack{
                    
                    ProgressView(value: progress)
                        .tint(data.orange)
                        .padding(.horizontal, 25)
                    
                    Text("\(progress * 100, specifier: "%.1f")%")
                        .foregroundColor(data.orange)
                        .font(Font.custom("Inter", size: 14))
                        .bold()
                        .padding(.trailing, 10)
                }
                .padding(.top, 5)
            }
        }
        .frame(width: 318, height: 214)
        .background(data.customGray)
        .background(.black.opacity(0.3))
        .cornerRadius(48)
        .overlay(
            RoundedRectangle(cornerRadius: 48)
                .stroke(.gray, lineWidth: 0.2)
        )
        .shadow(radius: 10)
    }
}
