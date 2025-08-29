//
//  DepplinksDemoApp.swift
//  DepplinksDemo
//
//  Created by Thongchai Subsaidee on 28/8/2568 BE.
//

import SwiftUI
import Observation
import UserNotifications

class CustomAppDelegate: NSObject, UIApplicationDelegate, UNUserNotificationCenterDelegate {
    
    var app: DepplinksDemoApp?
    
    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey : Any]? = nil) -> Bool {
        UNUserNotificationCenter.current().delegate = self
        return true
    }
    
    func userNotificationCenter(_ center: UNUserNotificationCenter, didReceive response: UNNotificationResponse) async {        
        if let deeplink = response.notification.request.content.userInfo["deeplink"] as? String, let url = URL(string: deeplink) {
            app?.navigationManager.handleDeepLinks(url: url)
        }
    }
    
}

@Observable
class NavigationManager {
    var path = NavigationPath()
    
    func handleDeepLinks(url: URL) {
        guard let components = URLComponents(url: url, resolvingAgainstBaseURL: false) else { return }
        
        print(components)
        
        let paths = components.path.split(separator: "/").map(String.init)
        
        print(paths)
        
        for eachPath in paths {
            print(eachPath)
            path.append(Dog(name: eachPath))
        }
        
    }
}

@main
struct DepplinksDemoApp: App {
    
    @UIApplicationDelegateAdaptor var  appDelegate: CustomAppDelegate
    @State var navigationManager = NavigationManager()
    
    var body: some Scene {
        WindowGroup {
            NavigationStack(path: $navigationManager.path) {
                ContentView()
                    .onAppear {
                        appDelegate.app = self
                    }
                    .onOpenURL { url in
                        navigationManager.handleDeepLinks(url: url)
                    }
            }
        }
    }
}
