import SwiftUI
import Combine



func geneateString(_ grades: [String]) -> String{
    var l = ""
    
    for i in grades{
        if i != grades.last{
            l.append("\(i), ")
        }
        else{ l.append(i) }
    }
    
    return l
}

private var dataShare = SharedData()


struct courseItem: View {
    
    @State var title: String
    let imageName: String
    let colorName: Color
    let gradesList: [String]
    var progress = 0.85

    
    var body: some View{

            VStack(spacing: 0){
                HStack{
                    Text("\(title)")
                        .foregroundColor(.black)
                        .font(Font.custom("Viga-Regular", size: 18))
                    
                    Spacer()
                    
                    ZStack{
                        Circle()
                            .frame(maxWidth: 21, maxHeight: 21)
                            .foregroundColor(.white)
                            .glassEffect()
                            .shadow(radius: 0)
                        
                        Image(systemName: imageName)
                            .resizable()
                            .frame(maxWidth: 10, maxHeight: 10)
                            .foregroundColor(dataShare.matchaCream)
                    }
                }
                .padding(.horizontal, 15)
                .padding(.top, 15)
                
                HStack{
                    Text("Current: B")
                        .foregroundColor(dataShare.matchaCream.opacity(0.7))
                        .font(Font.custom("Viga-Regular", size: 14))
                        .padding(.leading, 15)
                    
                    Spacer()
                }
                .padding(.top, 20)
                
                HStack{
                    Text("Target: A+")
                        .foregroundColor(dataShare.matchaCream.opacity(0.7))
                        .font(Font.custom("Viga-Regular", size: 14))
                        .padding(.leading, 15)
                    
                    Spacer()
                }
                .padding(.bottom, 5)
                
                ProgressView(value: progress)
                    .padding(.horizontal, 15)
                    .padding(.bottom, 15)
                    .tint(.orange)
      
            }
            .frame(maxWidth: 180,  maxHeight: 180)
            .background(Color(.sRGB, red: 243/255, green: 237/255, blue: 230/255))
            .cornerRadius(26)
            .padding(.vertical, 5)
            .padding(.horizontal, 10)
            .shadow(radius: 15)
        
    }
}







struct newCourseItem : View{
    @State var imageName: String
    @State var courseName: String
    @State var courseCredits: String
    @State var colourName: Color
    
    var body: some View {
        HStack{
            ZStack{
                Rectangle()
                    .fill(colourName.opacity(0.2))
                    .frame(maxWidth: 35, maxHeight: 45)
                    .cornerRadius(10)
                    .padding(.vertical, 5)
                
                Image(systemName: imageName)
                    .foregroundColor(colourName.opacity(0.7))
            }
            .padding(.leading, 20)
            
            Spacer()
            
            VStack{
                Text(courseName)
                    .font(Font.custom("Viga-regular", size: 18))
                    .foregroundColor(.black)
                
                Text("Credits: \(courseCredits)")
                    .foregroundColor(.black.opacity(0.6))
                    .font(Font.custom("Viga-regular", size: 14))
            }
            
            Spacer()
            
            VStack{
                Text("90%")
                    .foregroundColor(dataShare.matchaCream.opacity(0.7))
                    .font(Font.custom("Viga-regular", size: 18))
                
                Text("GRADE: N/A")
                    .foregroundColor(.black.opacity(0.3))
                    .font(Font.custom("Viga-regular", size: 12))
            }
            .padding(.trailing, 20)
        }
        .frame(maxWidth: .infinity, maxHeight: 80)
        .background(.white.opacity(0.8))
        .cornerRadius(13)
    }
}

struct DateEventElement : View {
    
    @State var elementText: String?
    @State var eventDate: Date
    
    var body: some View {
        HStack{
            ZStack{
                Rectangle()
                    .fill(.yellow.opacity(0.2))
                    .frame(maxWidth: 50, maxHeight: 60)
                    .cornerRadius(15)
                
                Image(systemName: "pencil")
                    .resizable()
                    .frame(maxWidth: 30, maxHeight: 30)
                    .foregroundColor(.yellow)
            }
            .padding(.horizontal, 10)
            
            Spacer()
            
            VStack{
                Spacer()
                
                HStack{
                    Text(elementText ?? "no events")
                        .font(Font.custom("Viga-regular", size: 18))
                        .foregroundColor(.black)
                    
                    Spacer()
                }

                Text("\(eventDate)")
                    .foregroundColor(dataShare.matchaCream.opacity(0.7))
                    .font(Font.custom("Viga-regular", size: 16))
                
                Spacer()
            }
            
            Spacer()
        }
        .frame(maxWidth: .infinity, maxHeight: 70)
        .background(Color(.sRGB, red: 243/255, green: 237/255, blue: 230/255, opacity: 0.7))
        .cornerRadius(25)
        .padding(.horizontal, 15)
    }
}


struct GradeCategoriesItem : View {
    @State var workType: String
    @State var weight: Double = 15
    @State var grades: [Int] = [90, 85, 67]
        
    var body: some View {
        let gpa = calculateTypeOfWorkGpa(1 + self.weight / 100, self.grades)
        
        VStack{
            VStack{
                HStack{
                    Text(workType)
                        .font(Font.custom("Viga-regular", size: 23))
                        
                    
                    Spacer()
                    
                    Text("\(Int(gpa))")
                        .foregroundColor(dataShare.matchaCream)
                        .font(Font.custom("Viga-regular", size: 20))
                        .bold()
                        .frame(maxWidth: 45, maxHeight: 25)
                        .background(dataShare.matchaCream.opacity(0.5))
                        .cornerRadius(8)
                        .offset(y: 7)
                        
                }
                .padding(.top, 15)
                
                HStack{
                    Text("Weighted \(Int(weight))%")
                        .opacity(0.7)
                        .padding(.bottom, 10)
                        .font(Font.custom("Viga-regulat", size: 16))
                    
                    Spacer()
                }
                
                ProgressView(value: gpa)
                    .tint(.orange)
                    .padding(.bottom, 15)
            }
            .padding(.horizontal, 20)
        }
        .frame(maxWidth: .infinity, idealHeight: 100)
        .background(.white)
        .cornerRadius(20)
        .padding(.horizontal, 25)
        .shadow(radius: 20)
    }
}


struct workResults : View {
    @State var workNames: [String]
    @State var workResults: [Int]
    
    var body: some View {
        VStack{
            
        }
    }
}


func calculateTypeOfWorkGpa(_ weight: Double, _ grades: [Int]) -> Double{
    var sum: Double = 0
    let lenght: Double = Double(grades.count)
    var GPA: Double = 0
    
    for x in grades{
        sum += Double(x) * weight
    }
    
    GPA = sum / lenght
    
    return GPA
}


struct courseViewItem: View {
    let color: Color
    let course: Course
    
    var body: some View {
        HStack{
            ZStack{
                Rectangle()
                    .fill(color.opacity(0.5))
                    .frame(maxWidth: 50, maxHeight: 60)
                    .cornerRadius(15)
                
                Image(systemName: "pencil")
                    .foregroundColor(color)
                    .frame(maxWidth: 45, maxHeight: 45)
            }
            .padding(.leading, 25)
            .padding(.vertical, 10)
            
            Spacer()
            
            VStack{
                HStack{
                    Text(course.name)
                        .foregroundColor(.black)
                    
                    Spacer()
                }
                
                HStack{
                    Text(course.grade ?? "")
                    
                    Text(course.gradePercentage ?? "")
                        .opacity(0.6)
                }
                .font(Font.custom("Viga-regular", size: 20))
                .foregroundColor(.black)
                .padding(.leading, 25)
            }
            
            Spacer()
        }
        .frame(maxWidth: .infinity)
        .frame(height: 90)
        .background(.white)
        .cornerRadius(25)
        .padding(.horizontal, 25)
        .padding(.top, 15)
    }
}


struct courseCategory : View {
    @State var text: String
    
    var body: some View {
        Text(text)
            .foregroundColor(.black)
            .padding(.horizontal, 20)
            .padding(.vertical, 10)
            .background(dataShare.matchaCream)
            .cornerRadius(15)
            .padding(.leading, 15)
            .font(Font.custom("Viga-regular", size: 16))
    }
}
