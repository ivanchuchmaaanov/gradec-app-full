//
//  GradeCApp.swift
//  GradeC
//
//  Created by Иван Чучманов on 22.01.2026.
//

import SwiftUI
import Combine
import Firebase

@main
struct GradeCApp: App {
    
    @StateObject private var avatarStore = AvatarStore()
    @ObservedObject var appViewModel = AppViewModel()
    
    init(){
        FirebaseApp.configure()
        
        if UserDefaults.standard.bool(forKey: "isLogin"){
            appViewModel.isLogin = true
        }
        else{
            appViewModel.isLogin = false
        }
    }

    var body: some Scene {
        WindowGroup {
            if appViewModel.isLogin{
                ContentView()
                    .environmentObject(AvatarStore())
                    .environmentObject(appViewModel)
                    .preferredColorScheme(.dark)
            }
            else {
                AutorizationView()
                    .environmentObject(appViewModel)
            }
        }
    }
}
