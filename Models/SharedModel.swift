import Combine
import SwiftUI

class SharedData: ObservableObject {
    @Published var testWeight = "1.2"
    @Published var classWorkWeight = "1.1"
    @Published var homeWorkWeight = "1.15"
    @Published var projectWeight = "1.4"
    @Published var quzzesWeight = "1.15"
    @Published var finalExamWeight = "1.25"
    @Published var participationWeight = "1.05"
    @Published var labsWEight = "1.3"
    @Published var notificationState: Bool = true
    @Published var goalGrade = "4.0"
    
    
    //Colors
    @Published var milkyHoney: Color = Color(red: 255/255, green: 231/255, blue: 208/255, opacity: 0.4)
    @Published var matchaCream: Color = Color(.sRGB, red: 119/255, green: 217/266, blue: 136/255)
    @Published var orange: Color = Color(.sRGB, red: 235/255, green: 119/255, blue: 57/255)
    @Published var customGray: Color = Color(.sRGB, red: 42/255, green: 42/255, blue: 42/255)
    @Published var secondOrange: Color = Color(.sRGB, red: 241/255, green: 160/255, blue: 106/255)
    @Published var textColor: Color = Color(.sRGB, red: 255/255, green: 231/255, blue: 208/255)
}
