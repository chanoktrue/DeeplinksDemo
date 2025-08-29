//
//  ContentView.swift
//  DepplinksDemo
//
//  Created by Thongchai Subsaidee on 28/8/2568 BE.
//

import SwiftUI

struct Dog: Identifiable, Hashable {
    let id = UUID()
    let name: String
}

struct ContentView: View {
    
    let dogs = [
        Dog(name: "1"),
        Dog(name: "2"),
        Dog(name: "3"),
        Dog(name: "4")
    ]
    
    var body: some View {
        
        VStack {
            Button("Request push notification") {
                UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .badge, .sound]) { _, _ in }
            }
            
            
            List(dogs) { dog in
                NavigationLink(value: dog) {
                    Text("Dog \(dog.name)")
                }
            }
            .navigationDestination(for: Dog.self) { dog in
                VStack {
                    Image(systemName: "dog.fill")
                        .resizable()
                        .scaledToFit()
                    Text("Dog \(dog.name)")
                }
                .padding()
            }
        }
    }
}

#Preview {
    NavigationStack {
        ContentView()
    }
    
}
