//
//  NotificationsView.swift
//  GradeC
//
//  Created by Иван Чучманов on 16.03.2026.
//

import SwiftUI
import Combine

struct NotificationsView: View {
    @ObservedObject private var data = SharedData()
    private var checkStates: [Bool] = []
    
    var body: some View {
        
        ScrollView{
            
            VStack{
                
                ZStack{
                    
                    Text("Notifications")
                        .foregroundColor(data.textColor)
                        .font(Font.custom("Inter", size: 22))
                        .bold()
                    
                    Menu{
                        
                        Button{
 
                        } label: {
                            Label("Read All", systemImage: "checkmark.circle")
                        }
                        
                        Button{
                            
                        } label : {
                            Label("Clear", systemImage: "trash")
                        }
                    } label: {
                        Image(systemName: "circle.grid.2x2.fill")
                            .padding(10)
                            .glassEffect()
                            .foregroundColor(data.textColor)
                    }
                    .offset(x: 130)
                }
                
                HStack{
                    
                    Text("TODAY")
                        .foregroundColor(data.milkyHoney)
                        .font(Font.custom("Inter", size: 10))
                        .bold()
                        .kerning(2)

                    Spacer()
                }
                .padding(.horizontal, 45)
                .padding(.top, 30)
                .offset(y: 10)
                
                NotificationStack(notificationTitle: "Grade Update", notificationType: "grade", notificationDescription: "Your grade has been updated to 85%", notificationDate: Date(), checkState: false)
                
                NotificationStack(notificationTitle: "Upcoming \nDeadline", notificationType: "deadline", notificationDescription: "The final submission for Macroeconomics Thesis is ddue in 4 hours", notificationDate: Date(), checkState: false)
                
                HStack{
                    
                    Text("YESTERDAY")
                        .foregroundColor(data.milkyHoney)
                        .font(Font.custom("Inter", size: 10))
                        .bold()
                        .kerning(2)

                    Spacer()
                }
                .padding(.horizontal, 45)
                .padding(.top, 20)
                
                NotificationStack(notificationTitle: "New Study \nMaterial", notificationType: "deadline", notificationDescription: "The final submission for Macroeconomics Thesis is ddue in 4 hours", notificationDate: Date(), checkState: true)
                
                Spacer()
                
                weeklySummaryStack()
                    .padding(.top, 40)
            }
            .padding(.bottom, 35)
        }
        .frame(maxWidth: .infinity)
        .scrollIndicators(.hidden)
        .background(Color(.sRGB, red: 27/255, green: 27/255, blue: 27/255))
    }
}

#Preview {
    NotificationsView()
}
