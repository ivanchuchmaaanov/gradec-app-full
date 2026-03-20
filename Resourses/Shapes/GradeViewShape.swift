//
//  GradeViewShape.swift
//  GradeC
//
//  Created by Иван Чучманов on 11.03.2026.
//

import SwiftUI
import Combine


struct TypeOfWorkStack: View {
    
    @ObservedObject private var data = SharedData()
    let category: Category
    let subjectName: String
    
    var percentage: Double {
        
        let totalScore = category.assignments.reduce(0) { $0 + $1.score }
        let totalMax = category.assignments.reduce(0) { $0 + $1.maxScore }
        
        if totalMax == 0 { return 0 }
        
        return (totalScore / totalMax) * 100
    }
    
    var progress: Double {
        
        let totalScore = category.assignments.reduce(0) { $0 + $1.score }
        let totalMax = category.assignments.reduce(0) { $0 + $1.maxScore }
        
        if totalMax == 0 { return 0 }
        
        return totalScore / totalMax
    }
    
    var body: some View {
        HStack{
            
            Rectangle()
                .fill(data.orange)
                .frame(width: 6, height: 200)
                .offset(x: -16)
                .shadow(color: data.orange, radius: 15)
            
            VStack{
                
                HStack {
                    
                    Text(category.name)
                        .font(Font.custom("Inter", size: 18))
                        .bold()
                        .foregroundColor(data.textColor)
                    
                    Spacer()
                    
                    Text("\(Int(percentage))%")
                        .bold()
                        .font(Font.custom("Inter", size: 18))
                        .foregroundColor(data.orange)
                }
                .padding(.top, 10)
                
                HStack {
                    
                    Text("Weight: \(category.weight, default: "%.1f")")
                        .font(Font.custom("Inter", size: 14))
                        .kerning(1)
                        .foregroundColor(data.milkyHoney)
                    
                    Spacer()
                }
                
                ProgressView(value: progress)
                    .tint(data.orange)
                    .padding(.top, 10)
                
                List {

                    ForEach(category.assignments) { assignment in
                        
                        HStack{
                            
                            Text(assignment.title)
                                .font(.caption)
                            
                            Text("\(Int(assignment.score)) / \(Int(assignment.maxScore))")
                                .bold()
                            
                        }
                        .swipeActions{
                            Button(role: .destructive){
                                Task{
                                    do{
                                        try await deleteGrade(workName: assignment.title, typeOfWork: category.name, subjectId: subjectName)
                                    } catch {
                                        print(error.localizedDescription)
                                    }
                                }
                            } label : {
                                Label("Delete", systemImage: "trash")
                            }
                        }
                    }

                }
                .scrollContentBackground(.hidden)
                .scrollIndicators(.hidden)
                .background(.clear)
                
                Spacer()
            }
        }
        .padding()
        .frame(width: 318)
        .background(data.customGray)
        .cornerRadius(32)
        .overlay(
            RoundedRectangle(cornerRadius: 32)
                .stroke(.gray, lineWidth: 0.5)
        )
        .shadow(radius: 15)
        
    }
}

struct AssignmentCard: View {
    
    let assignment: Assignment
    
    var body: some View {
        
        HStack{
            
            Text(assignment.title)
                .font(.caption)
            
            Text("\(Int(assignment.score)) / \(Int(assignment.maxScore))")
                .bold()
            
        }
        .frame(width: 280, height: 60)
        .background(.black.opacity(0.2))
        .cornerRadius(24)
    }
}
