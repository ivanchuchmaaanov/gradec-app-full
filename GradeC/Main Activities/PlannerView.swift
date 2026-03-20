//
//  PlannerView.swift
//  GradeC
//
//  Created by Иван Чучманов on 26.02.2026.
//

import SwiftUI

struct PlannerView: View {
    @ObservedObject private var dataShare = SharedData()
    @State private var selectedDate: Date = Date()
    @State private var goToAllEvents: Bool = false
    @State private var addEvent: Bool = false
    
    var body: some View {
        NavigationStack{
            VStack{
                ZStack{
                    Rectangle()
                        .fill(dataShare.matchaCream)
                        .frame(maxHeight: 200)
                        .cornerRadius(25)
                        .ignoresSafeArea()
                        .padding(.horizontal, 11)
                        .shadow(radius: 20)
                    
                    
                    HStack{
                        Text("Planner")
                            .foregroundColor(dataShare.milkyHoney)
                            .font(Font.custom("Viga-regular", size: 34))
                            .padding(.leading, 25)
                        
                        Spacer()
                        
                        Button{
                            addEvent = true
                        } label : {
                            Text("+")
                                .foregroundColor(dataShare.milkyHoney)
                        }
                        .frame(maxWidth: 70, maxHeight: 70)
                        .buttonStyle(.glassProminent)
                        .padding(.trailing, 15)
                        .sheet(isPresented: $addEvent){
                            VStack{
                                HStack{
                                    Text("Add Event")
                                        .foregroundColor(dataShare.matchaCream)
                                        .font(Font.custom("Viga-regular", size: 30))
                                    
                                    Spacer()
                                }
                                .padding(.horizontal, 35)
                                .padding(.top, 30)
                                
                                Spacer()
                            }
                            .frame(maxWidth: .infinity)
                            .background(dataShare.milkyHoney)
                        }
                        
                    }
                    .offset(y: 40)
                }
                
                
                VStack{
                    DatePicker("Select Date", selection: $selectedDate,
                               in: ...Date(), displayedComponents: .date)
                    .datePickerStyle(.graphical)
                    .tint(dataShare.matchaCream)
                    .foregroundColor(.black)
                }
                .background(Color(.sRGB, red: 243/255, green: 237/255, blue: 230/255, opacity: 0.7))
                .cornerRadius(30)
                .padding(.horizontal, 10)
                .offset(y: 0)
                .shadow(radius: 25)
               
                
                VStack{
                    HStack{
                        Text("Upcoming Events")
                            .foregroundColor(dataShare.matchaCream)
                            .font(Font.custom("Viga-regular", size: 24))
                            .padding(.horizontal, 25)
                        
                        
                        Spacer()
                        
                        Button{
                            goToAllEvents = true
                        } label : {
                            Text("View all >")
                                .foregroundColor(dataShare.matchaCream.opacity(0.7))
                                .padding(.trailing, 25)
                                .font(Font.custom("Viga-regular", size: 14))
                        }
                        .navigationDestination(isPresented: $goToAllEvents){
                            EventView()
                        }
                    }
                    
                    ZStack{
                        ScrollView{
                            DateEventElement(elementText: "Math test", eventDate: selectedDate)
                        }
                        .scrollIndicators(.hidden)
                    }
                    
                    Spacer()
                }
                .offset(y: 35)
            }
            .background(dataShare.milkyHoney)
            .ignoresSafeArea()
        }
    }
}

#Preview {
    PlannerView()
}

