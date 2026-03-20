import SwiftUI
import Charts

struct GradeListView: View {
    
    @ObservedObject var dataShare: SharedData = SharedData()
    @State var selectedCourse: String = "Advanced Physic"
    @State private var goToAllGrades: Bool = false
    @State var selectedCourseID: String = ""
    @State var attendance: String = "98"
    @State private var openCalc: Bool = false
    @State private var openAttendanceSettings: Bool = false
    @State private var grade: String = ""
    
    var data: [(Date, Double)]
    
    var body: some View {
        NavigationStack{
            ScrollView{
                
                VStack {
                    
                    ZStack{
                        Text(selectedCourse)
                            .font(Font.custom("Inter", size: 22))
                            .foregroundColor(dataShare.textColor)
                            .bold()
                        
                        Menu{
                            
                            Button{
                                
                            } label : {
                                
                                Label("Edit Course", systemImage: "pencil")
                            }
                            
                            Button{
                                
                                openCalc = true
                            } label : {
                                
                                Label("Add Grade", systemImage: "plus.square")
                            }
                            
                            Button{
                                
                                Task{
                                    
                                    do{
                                        try await deleteCourse(courseID: selectedCourseID)
                                    } catch {
                                        print(error.localizedDescription)
                                    }
                                }
                            } label : {
                                
                                Label("Delete Course", systemImage: "trash")
                                    .tint(.red)
                            }
                        } label : {
                            
                            ZStack{
                                
                                Image(systemName: "circle.grid.2x2.fill")
                                    .foregroundColor(dataShare.textColor)
                            }
                            .frame(width: 35, height: 35)
                            .glassEffect()
                        }
                        .offset(x: 145)
                        .navigationDestination(isPresented: $openCalc){
                            CalculateView(data: dataShare, courseName: selectedCourse)
                        }
                    }
                    .padding(.top, 75)
                    
                    HStack{
                        
                        Spacer()
                        
                        NavigationLink(destination:
                                        Grades(courseName: selectedCourse, grade: $grade, subjectId: selectedCourseID)){
                            
                            curentGradeStack(data: dataShare, currentGrade: "95", gradeLetter: "A")
                        }
                        
                        Spacer()
                        
                        Button{
                            
                            openAttendanceSettings = true
                        } label : {
                            
                            attendanceStack(data: dataShare, attendance: attendance)
                        }
                        .sheet(isPresented: $openAttendanceSettings){
                            
                            VStack{
                                
                                Text("Attendance")
                                    .foregroundColor(dataShare.textColor)
                                    .font(Font.custom("Inter", size: 18))
                                    .bold()
                                    .padding(.top, 20)
                                
                                Spacer()
                                
                                customtextField(text: $attendance, title: "SET VALUE", imageName: "scope")
                                
                                Spacer()
                            }
                            .frame(maxWidth: .infinity, maxHeight: .infinity)
                            .background(Color(.sRGB, red: 27/255, green: 27/255, blue: 27/255))
                        }
                            
                        
                        Spacer()
                    }
                    .frame(width: 318)
                    .padding(.top, 20)
                    
                    nextExamStack(data: dataShare, examName: "Midrem 1:\nMechanics")
                        .padding(.top, 10)
                    
                    HStack{
                        
                        VStack{
                            
                            HStack{
                                
                                Text("GPA Trend")
                                    .foregroundColor(dataShare.textColor)
                                    .font(Font.custom("Inter", size: 22))
                                    .bold()
                                
                                Spacer()
                            }
                            
                            HStack{
                                
                                Text("Fall Semester Overview")
                                    .foregroundColor(dataShare.milkyHoney)
                                    .font(Font.custom("Inter", size: 13))
                                
                                Spacer()
                            }
                        }
                        
                        ZStack{
                            
                            Rectangle()
                                .fill(dataShare.matchaCream.opacity(0.2))
                                .frame(width: 85, height: 32)
                                .cornerRadius(9999)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 9999)
                                        .stroke(dataShare.matchaCream, lineWidth: 0.3)
                                )
                            
                            HStack{
                                
                                Image(systemName: "arrow.up")
                                    .bold()
                                
                                Text("+2.4%")
                                    .font(Font.custom("Inter", size: 12))
                                    .bold()
                            }
                            .foregroundColor(dataShare.matchaCream)
                        }
                        .shadow(color: dataShare.matchaCream, radius: 15)
                    }
                    .frame(width: 318)
                    .padding(.horizontal, 20)
                    .padding(.top, 40)
                    
                    Chart {
                        ForEach(data, id: \.0) { item in
                            LineMark(
                                x: .value("Date", item.0),
                                y: .value("GPA", item.1)
                            )
                        }
                    }
                    .frame(height: 220)
                    .padding(.horizontal, 35)
                    .padding(.top, 15)
                    
                    Spacer()
                }
                .frame(maxWidth: .infinity)
            }
            .background(Color(.sRGB, red: 27/255, green: 27/255, blue: 27/255))
            .ignoresSafeArea()
            .scrollIndicators(.hidden)
        }
    }
}

#Preview {
    GradeListView(dataShare: SharedData(), data: [(Date(), 3.4)])
}
