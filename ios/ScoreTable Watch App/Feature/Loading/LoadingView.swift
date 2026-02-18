//
//  LoadingView.swift
//  Runner
//
//  Created by Juri Elonen on 17.1.2026.
//
import SwiftUI

struct LoadingView: View {
    // MARK: - Properties
    
    /// The view model that manages the logic and state for this view.
    @ObservedObject var viewModel: LoadingViewModel
    
    // MARK: - Body
    
    var body: some View {
        
        ZStack {
            Color.black
                .opacity(0.6)
                .edgesIgnoringSafeArea(.all)
            
            VStack {
                ProgressView("Loading...")
                    .progressViewStyle(CircularProgressViewStyle(tint: .white))
                    .foregroundColor(.white)
                    .fontWeight(.bold)
                    .font(Font.custom("Kode Mono", size: 16))
            }
        }
        .onAppear {
            viewModel.fetchCurrentMatch()
        }
        .alert(isPresented: Binding<Bool>(
            get: { viewModel.errorMessage != nil },
            set: { _ in viewModel.errorMessage = nil }
        )) {
            Alert(
                title: Text("Error"),
                message: Text(viewModel.errorMessage ?? "An unknown error occurred."),
                dismissButton: .default(Text("OK"))
            )
        }
        
    }
}
