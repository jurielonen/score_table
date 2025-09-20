//
//  ContentView.swift
//  ScoreTable Watch App
//
//  Created by Juri Elonen on 13.9.2025.
//


import SwiftUI

struct ContentView: View {
    
    @StateObject private var contentViewModel = ContentViewModel()
    
    var body: some View {
        VStack {
            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundStyle(.tint)
            Text("Hello, world!")
            Button("Send Message", action: {
                print("Sending message...")
                contentViewModel.sendMessage()
            })
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
