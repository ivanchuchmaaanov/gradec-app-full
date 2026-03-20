//
//  AcademicYear.swift
//  GradeC
//
//  Created by Иван Чучманов on 06.02.2026.
//

import SwiftUI

struct Grades: View {

    @ObservedObject private var data = SharedData()
    @State var courseName: String = "Math"
    @Binding var grade: String
    
 
    let subjectId: String
    @StateObject private var vm = SubjectViewModel()
    
    var body: some View {
        ScrollView(showsIndicators: false){
            VStack{
                
                VStack{
                    
                    Text(courseName)
                        .foregroundColor(data.textColor)
                        .font(Font.custom("Inter", size: 22))
                        .bold()
                    
                    VStack{
                        
                        Text("OVERALL GRADE")
                            .kerning(1.5)
                            .foregroundColor(data.milkyHoney)
                            .font(Font.custom("Inter", size: 14))
                            .padding(.top, 20)
                        
                        ZStack{
                            
                            Text(calculateOverAllGPA())
                                .font(Font.custom("Inter", size: 44))
                                .bold()
                            
                            Text("%")
                                .offset(x: 40, y: 10)
                                .bold()
                        }
                        .foregroundColor(data.orange)
                        .padding(.top, 10)
                        .offset(x: -5)
                        .shadow(color: data.orange, radius: 15)
                        
                        Spacer()
                    }
                    .frame(width: 318, height: 150)
                    .background(data.customGray)
                    .cornerRadius(32)
                    .overlay(
                        RoundedRectangle(cornerRadius: 32)
                            .stroke(.gray, lineWidth: 0.5)
                    )
                    .padding(.top, 20)
                    .shadow(radius: 15)
                }
                .padding(.top, 75)
                
                HStack{
                    
                    Text("Grade Categories")
                        .foregroundColor(data.textColor)
                        .font(Font.custom("Inter", size: 14))
                        .bold()
                    
                    Spacer()
                    
                    Text("WEIGHTED")
                        .font(Font.custom("Inter", size: 14))
                        .kerning(1)
                        .foregroundColor(data.milkyHoney)
                }
                .frame(width: 318)
                .padding(.top, 35)
                
                VStack(spacing: 20) {
                    
                    ForEach(vm.categories) { category in
                        
                        TypeOfWorkStack(category: category, subjectName: subjectId)
                    }
                }
                .task {
                    await vm.loadData(subjectId: subjectId)
                }
                .padding()
                .padding(.bottom, 70)
                
                Spacer()
            }
        }
        .frame(maxWidth: .infinity)
        .background(Color(.sRGB, red: 27/255, green: 27/255, blue: 27/255))
        .ignoresSafeArea()
    }
    
    func calculatePercent(_ category: Category) -> String {

        let score = category.assignments.reduce(0) { $0 + $1.score }
        let max = category.assignments.reduce(0) { $0 + $1.maxScore }

        if max == 0 { return "0" }

        let percent = (score / max) * 100
        return String(format: "%.0f", percent)
    }
    
    func calculateProgress(_ category: Category) -> Double {

        let score = category.assignments.reduce(0) { $0 + $1.score }
        let max = category.assignments.reduce(0) { $0 + $1.maxScore }

        if max == 0 { return 0 }

        return score / max
    }
    
    func calculateOverAllGPA() -> String {
        
        let totalScore = vm.categories.reduce(0.0) { total, category in
            total + category.assignments.reduce(0.0) { $0 + $1.score }
        }
        
        let totalMaxScore = vm.categories.reduce(0.0) { total, category in
            total + category.assignments.reduce(0.0) { $0 + $1.maxScore }
        }
        
        guard totalMaxScore > 0 else { return "0" }
        
        let percentage = (totalScore / totalMaxScore) * 100
        
        grade = String(format: "%.0f", percentage)
        return String(format: "%.0f", percentage)
    }
}

#Preview {
    Grades( grade: .constant("98"), subjectId: "testSubject")
}
