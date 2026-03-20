//
//  CalculateViewShapes.swift
//  GradeC
//
//  Created by Иван Чучманов on 10.03.2026.
//

import SwiftUI

struct buttonsGrid : View {
    @Binding var text: String
    @State private var data = SharedData()
    
    var body: some View {
        
        Grid{
            
            GridRow{
                
                Button("1"){
                    text += "1"
                }
                .frame(width: 95, height: 60)
                .background(data.customGray)
                .cornerRadius(9999)
                .font(Font.custom("Inter", size: 24))
                .bold()
                .foregroundColor(data.textColor)
                
                
                Button("2"){
                    text += "2"
                }
                .frame(width: 95, height: 60)
                .background(data.customGray)
                .cornerRadius(9999)
                .font(Font.custom("Inter", size: 24))
                .bold()
                .foregroundColor(data.textColor)
                
                Button("3"){
                    text += "3"
                }
                .frame(width: 95, height: 60)
                .background(data.customGray)
                .cornerRadius(9999)
                .font(Font.custom("Inter", size: 24))
                .bold()
                .foregroundColor(data.textColor)
            }
            
            GridRow{
                
                Button("4"){
                    text += "4"
                }
                .frame(width: 95, height: 60)
                .background(data.customGray)
                .cornerRadius(9999)
                .font(Font.custom("Inter", size: 24))
                .bold()
                .foregroundColor(data.textColor)
                
                Button("5"){
                    text += "5"
                }
                .frame(width: 95, height: 60)
                .background(data.customGray)
                .cornerRadius(9999)
                .font(Font.custom("Inter", size: 24))
                .bold()
                .foregroundColor(data.textColor)
                
                Button("6"){
                    text += "6"
                }
                .frame(width: 95, height: 60)
                .background(data.customGray)
                .cornerRadius(9999)
                .font(Font.custom("Inter", size: 24))
                .bold()
                .foregroundColor(data.textColor)
            }
            .padding(.top, 15)
            
            GridRow{
                
                Button("7"){
                    text += "7"
                }
                .frame(width: 95, height: 60)
                .background(data.customGray)
                .cornerRadius(9999)
                .font(Font.custom("Inter", size: 24))
                .bold()
                .foregroundColor(data.textColor)
                
                Button("8"){
                    text += "8"
                }
                .frame(width: 95, height: 60)
                .background(data.customGray)
                .cornerRadius(9999)
                .font(Font.custom("Inter", size: 24))
                .bold()
                .foregroundColor(data.textColor)
                
                Button("9"){
                    text += "9"
                }
                .frame(width: 95, height: 60)
                .background(data.customGray)
                .cornerRadius(9999)
                .font(Font.custom("Inter", size: 24))
                .bold()
                .foregroundColor(data.textColor)
            }
            .padding(.top, 15)
            
            GridRow{
                
                Button("."){
                    text += "."
                }
                .frame(width: 95, height: 60)
                .background(data.customGray)
                .cornerRadius(9999)
                .font(Font.custom("Inter", size: 24))
                .bold()
                .foregroundColor(data.textColor)
                
                Button("0"){
                    text += "0"
                }
                .frame(width: 95, height: 60)
                .background(data.customGray)
                .cornerRadius(9999)
                .font(Font.custom("Inter", size: 24))
                .bold()
                .foregroundColor(data.textColor)
                
                Button{
                    if text.count != 0 { text.removeLast() }
                } label : {
                    Image(systemName: "delete.backward")
                        .resizable()
                        .frame(width: 30, height: 25)
                }
                .frame(width: 95, height: 60)
                .background(data.customGray)
                .cornerRadius(9999)
                .font(Font.custom("Inter", size: 24))
                .bold()
                .foregroundColor(data.textColor)
            }
            .padding(.top, 15)
        }
    }
}


struct customtextField : View {
    @Binding var text: String
    @State var title: String = ""
    @State var imageName: String = ""
    @ObservedObject var data = SharedData()
    
    var body: some View {
        
        ZStack{
            
            TextField("", text: $text)
                .padding()
                .padding(.leading, 35)
                .frame(width: 318)
                .glassEffect()
                .padding(.horizontal, 30)
                .foregroundColor(data.textColor)
                .font(Font.custom("Inter", size: 14))
                .bold()
            
            Text(title)
                .background(Color(.sRGB, red: 27/255, green: 27/255, blue: 27/255))
                .foregroundColor(data.milkyHoney)
                .font(Font.custom("Inter", size: 11))
                .offset(x: -70, y: -25)
                .bold()
            
            Image(systemName: imageName)
                .resizable()
                .frame(width: 16, height: 13)
                .foregroundColor(data.milkyHoney)
                .bold()
                .offset(x: -130, y: 1)
        }
    }
}
