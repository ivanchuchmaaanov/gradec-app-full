import SwiftUI

struct GradeListView: View {
    
    @ObservedObject var dataShare: SharedData = SharedData()
    @Binding var className: String


    
    var body: some View {
        VStack {
            HStack{
                Text(className)
                    .foregroundColor(.white)
                    .font(Font.custom("Viga-Regular", size: 48))
                    .padding(.leading, 20)
                
                Spacer()
            }
            
            HStack{
                Text("GPA")
                    .foregroundColor(.white)
                    .font(Font.custom("Oswald", size: 24))
                    .bold()
                
                Spacer()
            }
            .padding(.horizontal, 35)
            .padding(.top, 45)
            .offset(y: 70)
            
            
            HStack{
                Text(dataShare.gpaPersantage[className]!)
                    .bold()
                Text("-")
                Text(dataShare.gpaLetter[className]!)
                    .padding(.trailing, 0)
                    .bold()
            }
            .foregroundStyle(LinearGradient(
                colors: [.mint, .green], startPoint: .topLeading, endPoint: .bottomTrailing
            ))
            .font(Font.custom("Viga-Regular", size: 68))
            
            HStack{
                Text("Target: A+")
                    .foregroundColor(.white.opacity(0.7))
                    .font(Font.custom("Viga-regular", size: 20))
            }
            .padding(.bottom, 20)
            
            
            VStack{
                HStack{
                    Text("My Progress: \(Int(dataShare.goalProgress[className]! * 100))%")
                        .foregroundColor(.white)
                        .font(Font.custom("Oswald", size: 20))
                        .bold()
                        .padding(.leading, 20)
                        .offset(y:-5)
                    
                    Spacer()
                }
                
                HStack{
                    ProgressView(value: dataShare.goalProgress[className])
                        .tint(.pink)
                        .padding(.horizontal, 40)
                }
            }
            .frame(maxWidth: .infinity, maxHeight: 110)
            .background(Color(.sRGB, red: 35/255, green: 35/255, blue: 35/255, opacity: 0.7))
            .cornerRadius(25)
            .padding(.horizontal, 20)
            .padding(.top, 25)
           
            
            List{
                let array = dataShare.mathGrades.map {(key, value) in (name: key, value: value)}
                
                
                ForEach(array, id: \.name) { item in
                        HStack {
                            Text(item.name)
                            Spacer()
                            Text("\(item.value)")
                        }
                        .padding(.horizontal, 20)
                        .swipeActions(edge: .trailing) {
                             Button(role: .destructive) {
                                 dataShare.mathGrades.removeValue(forKey: item.name)
                             } label: {
                                 Label("Удалить", systemImage: "trash")
                             }

                             Button {
                                 
                             } label: {
                                 Label("Изменить", systemImage: "pencil")
                             }
                             .tint(.blue)
                         }
                        
                    }

            }
            .frame(height: CGFloat(4) * 60)
            .scrollContentBackground(.hidden)
            .background(.black)
            .ignoresSafeArea()
            .scrollIndicators(.hidden)
            
                    
            Spacer()
        }
        .background(Image("bg"))
    }
}

#Preview {
    GradeListView(className: .constant("Math"))
}
