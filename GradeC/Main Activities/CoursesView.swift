import SwiftUI

struct CoursesView: View {
    @ObservedObject private var dataShare: SharedData = SharedData()
    @StateObject private var courseVM = CoursesViewModel()
    
    @State private var searchText: String = ""
    @State private var courseName: String = ""
    @State private var courseCredits: String = ""
    @State private var addNewCourseTrack: Bool = false
    @State private var buttonStates: [String: Bool] = [:]
    @State private var selectedCourseID: String? = nil
    @State private var addNewCourseCredits: String = ""
    @State private var addNewCourseGoal: String = ""
    
    let colors: [Color] = [.red, .blue, .green, .orange, .purple, .pink]
    
    var body: some View {
        NavigationStack{
            ScrollView{
                VStack {
                    
                    Text("My Courses")
                        .foregroundColor(dataShare.textColor)
                        .font(Font.custom("Inter", size: 18))
                        .bold()
                        .padding(.top, 15)
                    
                    ZStack{
                        
                        TextField("Search your courses...", text: $searchText)
                            .padding()
                            .padding(.leading, 35)
                            .glassEffect()
                            .submitLabel(.done)
                            .font(Font.custom("Inter", size: 14))
                            .foregroundColor(dataShare.textColor)
                            .bold()
                        
                        Image(systemName: "magnifyingglass")
                            .foregroundColor(.gray.opacity(0.3))
                            .frame(width: 25, height: 25)
                            .offset(x: -130)
                    }
                    .frame(width: 318)
                    .padding(.top, 20)
                    
                    VStack {
                        
                        VStack(spacing: 10) {
                            ForEach(courseVM.courses) { course in
                                
                                courseCard(data: dataShare, imageName: "character.book.closed", courseName: course.name, courseDescription: "course", courseProgress: 0.83, courseID: course.id ?? "")
                                
                            }
                        }
                        
                        // Кнопка добавления нового курса
                        Button {
                            addNewCourseTrack = true
                        } label: {
                            HStack {
                                Image(systemName: "plus.app")
                                    .foregroundColor(.white)
                                Text("Add New Course")
                            }
                            .padding(.horizontal, 50)
                            .padding(.vertical, 10)
                        }
                        .buttonStyle(.glassProminent)
                        .sheet(isPresented: $addNewCourseTrack) {
                            VStack {
                                
                                Text("Add New Course")
                                    .font(Font.custom("Inter", size: 22))
                                    .bold()
                                    .foregroundColor(dataShare.textColor)
                                    .kerning(0.5)
                                    .padding(.top, 25)
                                
                                Spacer()
                                
                                customtextField(text: $courseName, title: "COURSE NAME", imageName: "character")
                                
                                customtextField(text: $addNewCourseCredits, title: "COURSE CREDITS", imageName: "cedisign.circle")
                                    .padding(.top, 15)
                                
                                customtextField(text: $addNewCourseGoal, title: "TARGET GPA", imageName: "dot.scope")
                                    .padding(.top, 15)
                                
                                Spacer()
                                
                                Button {
                                    Task {
                                        do {
                                            try await addNewCourse(course: courseName, classCredits: Double(courseCredits) ?? 1.0, targetGPA: 4.00)
                                        } catch {
                                            print(error.localizedDescription)
                                        }
                                    }
                                    addNewCourseTrack = false
                                } label: {
                                    
                                    HStack{
                                        
                                        Text("ADD COURSE")
                                            .foregroundColor(dataShare.textColor)
                                            .kerning(0.5)
                                            .font(Font.custom("Inter", size: 14))
                                            .bold()
                                    }
                                    .frame(width: 300, height: 45)
                                    .background(dataShare.orange.opacity(0.08))
                                    .cornerRadius(32)
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 32)
                                            .stroke(dataShare.orange, lineWidth: 0.5)
                                    )
                                    .shadow(color: dataShare.orange, radius: 15)
                                }
                                .padding(.horizontal, 30)
                                .padding(.vertical, 10)
                                .padding(.bottom, 30)
                                .padding(.top, 15)
                            }
                            .frame(maxWidth: .infinity)
                            .background(Color(.sRGB, red: 27/255, green: 27/255, blue: 27/255))
                        }
                        
                        Spacer()
                    }
                    .padding(.top, 15)
                }
                .onAppear {
                    courseVM.fetchCourses()
                }
                .onDisappear {
                    courseVM.stopListening()
                }
            }
            .frame(maxWidth: .infinity)
            .background(Color(.sRGB, red: 27/255, green: 27/255, blue: 27/255))
            .scrollIndicators(.hidden)
        }
    }
}

#Preview {
    CoursesView()
}
