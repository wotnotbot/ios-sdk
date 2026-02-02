//
//  ContentView.swift
//  ChatbotSDK
//
//  Created by Developer on 02/02/26.
//

import SwiftUI
import WotNotSDK

struct ContentView: View {
    @State private var showingAlert = false
    @State private var alertMessage = ""
    @ObservedObject private var sdk = WidgetSDK.shared
    
    var body: some View {
        NavigationView {
            ZStack {
                SDKInitializationView(
                    onInitialized: {
                        // Callback is called after successful initialization
                        // The view will update automatically via @ObservedObject
                    },
                    onError: { error in
                        alertMessage = error
                        showingAlert = true
                    }
                )
                
                // Show floating button only after SDK is initialized
                // Use SDK's published initializationStatus to trigger view updates
                if case .initialized = sdk.initializationStatus {
                    VStack {
                        Spacer()
                        HStack {
                            Spacer()
                            FloatingChatButton()
                                .padding(20)
                        }
                    }
                    .zIndex(1000) // Ensure button is on top
                }
            }
        }
        .alert("Alert", isPresented: $showingAlert) {
            Button("OK") { }
        } message: {
            Text(alertMessage)
        }
    }
}


struct FloatingChatButton: View {
    var body: some View {
        Button(action: {
            openChat()
        }) {
            Image(systemName: "message.circle.fill")
                .font(.system(size: 24, weight: .medium))
                .foregroundColor(wn.getTheme()?.userMessageTextColor ?? Color.white)
                .frame(width: 56, height: 56)
                .background(
                    Circle()
                        .fill(wn.getTheme()?.accentPrimary ?? Color(red: 42/255, green: 124/255, blue: 255/255))
                )
        }
        .shadow(
            color: (wn.getTheme()?.black1 ?? Color.black).opacity(0.2),
            radius: 8,
            x: 0,
            y: 4
        )
    }
    
    private func openChat() {
        do {
            // Open conversation list in full screen instead of bottom sheet
            try wn.launchConversationList()
        } catch {
            print("Failed to open chat: \(error.localizedDescription)")
        }
    }
}

#Preview {
    ContentView()
}
