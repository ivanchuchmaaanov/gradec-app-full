import SwiftUI
import Combine

struct mainViewCourseTab : View {
    @ObservedObject var data: SharedData
    @State var courseName: String = ""
    @State var courseCredits: String = ""
    @State var gradeProgress: String = ""
    @State var imageName: String = ""
    @State var color: Color = .orange
    
    var body: some View {
        ZStack{
            Text("A")
                .foregroundColor(.gray.opacity(0.1))
                .font(Font.custom("Inter", size: 105))
                .offset(x: 50, y: 65)
                .bold()
                
            
            VStack{
                HStack{
                    ZStack{
                        Rectangle()
                            .fill(color.opacity(0.08))
                            .frame(width: 40, height: 40)
                            .cornerRadius(16)
                            .overlay(
                                RoundedRectangle(cornerRadius: 16)
                                    .stroke(data.orange, lineWidth: 0.3)
                            )
                        
                        Image(systemName: imageName)
                            .frame(width: 10, height: 14)
                            .foregroundColor(color)
                            .bold()
                    }
                    
                    Spacer()
                    
                    ZStack{
                        Circle()
                            .stroke(color, lineWidth: 3)
                            .frame(width: 40, height: 40)
                        
                        Text("\(gradeProgress)%")
                            .foregroundColor(data.textColor)
                            .font(Font.custom("Inter", size: 12))
                            .bold()
                    }
                }
                .padding(.horizontal, 5)
                .padding(.top, 25)
                
                Spacer()
                
                VStack{
                    HStack{
                        Text(courseName)
                            .foregroundColor(data.textColor)
                            .font(Font.custom("Inter", size: 18))
                            .bold()
                        
                        Spacer()
                    }
                    
                    HStack{
                        Text("\(courseCredits) Credits")
                            .font(Font.custom("Inter", size: 14))
                            .foregroundColor(data.milkyHoney)
                        
                        Spacer()
                    }
                }
            }
            .padding(.horizontal, 15)
            .padding(.bottom, 25)
            
        }
        .frame(width: 151, height: 192)
        .background(Color(.sRGB, red: 42/255, green: 42/255, blue: 42/255))
        .cornerRadius(32)
        .overlay(
            RoundedRectangle(cornerRadius: 32)
                .stroke(.gray.opacity(0.7), lineWidth: 0.3)
        )
        .shadow(radius: 15)
    }
}


struct mainViewCourseTabHorizontal : View {
    @ObservedObject var data: SharedData
    @State var courseName: String = ""
    @State var courseCredits: String = ""
    @State var gradeProgress: String = ""
    @State var imageName: String = ""
    @State var color: Color = .orange
    
    var body: some View {
        HStack{
            Rectangle()
                .fill(color)
                .frame(width: 6, height: 91)
                .offset(x: -12)
                .shadow(color: color, radius: 15)
            
            HStack{
                HStack{
                    ZStack{
                        Rectangle()
                            .fill(color.opacity(0.08))
                            .frame(width: 48, height: 48)
                            .cornerRadius(19.2)
                            .overlay(
                                RoundedRectangle(cornerRadius: 19.2)
                                    .stroke(color, lineWidth: 0.5)
                            )
                        
                        Image(systemName: imageName)
                            .resizable()
                            .foregroundColor(color)
                            .frame(width: 20, height: 18)
                        
                    }
                    
                    VStack{
                        HStack{
                            Text(courseName)
                                .foregroundColor(data.textColor)
                                .font(Font.custom("Viga-regular", size: 20))
                            
                            Spacer()
                        }
                        
                        
                        HStack{
                            Text("\(courseCredits) Credits")
                                .foregroundColor(data.milkyHoney)
                                .font(Font.custom("Ubuntu-regular", size: 16))
                            
                            Spacer()
                        }
                    }
                }
                .frame(width: 222.73, height: 48)
                
                VStack{
                    Spacer()
                    
                    HStack{
                        Text(gradeProgress)
                            .foregroundColor(data.textColor)
                            .font(Font.custom("Viga-regular", size: 24))
                        
                        Text("%")
                            .font(Font.custom("Ubuntu-medium", size: 14))
                            .foregroundColor(data.milkyHoney.opacity(0.7))
                    }
                    
                    ZStack{
                        Rectangle()
                            .fill(color.opacity(0.08))
                            .frame(width: 33, height: 21)
                            .cornerRadius(6)
                            .overlay(
                                RoundedRectangle(cornerRadius: 6)
                                    .stroke(color, lineWidth: 0.5)
                            )
                        
                        Text("A+")
                            .bold()
                            .foregroundColor(color)
                    }
                    
                    Spacer()
                }
                .frame(width: 50, height: 51)
            }
        }
        .frame(width: 319, height: 93)
        .background(Color(.sRGB, red: 42/255, green: 42/255, blue: 42/255))
        .cornerRadius(32)
        .overlay(
            RoundedRectangle(cornerRadius: 32)
                .stroke(.gray.opacity(0.8), lineWidth: 0.5)
        )
        .shadow(radius: 15)
    }
}
