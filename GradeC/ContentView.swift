import SwiftUI
import Foundation

struct ContentView: View {
    
    @State private var profileImage = Image("ProfileImage")
        .resizable()
    @State private var notifications: Bool = true
    @State private var backUpToIcloud: Bool = false
    @ObservedObject private var dataShare = SharedData()
    
    
       
    
    var body: some View {
        TabView {
            MainView()
                .ignoresSafeArea()
                .tabItem{
                    Label("Dashboard", systemImage: "list.clipboard.fill")
                }
            
            PlannerView()
                .tabItem{
                    Label("Planer", systemImage: "checklist")
                }
            

            CalculateView(data: SharedData())
                .tabItem{
                    Label("Сalculate", systemImage: "pencil")
                }


            ProfileView(data: SharedData(), notificationState: $notifications, backUpToIcloud: $backUpToIcloud)
                .tabItem{
                    Label("Profile", systemImage: "person.circle")
                }
        }
        .tint(dataShare.orange)
       
    }
}

#Preview {
    ContentView()
        .environmentObject(AvatarStore())
        .preferredColorScheme(.light)
        .environmentObject(AppViewModel())
}
