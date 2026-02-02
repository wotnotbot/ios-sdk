//
//  SDKInitializationView.swift
//  ChatbotSDK
//
//  Created by Developer on 02/02/26.
//

import SwiftUI
import WotNotSDK

struct SDKInitializationView: View {
    @State private var accountId: String = ""
    @State private var botId: String = ""
    @State private var accountKey: String = ""
    @State private var visitorKey: String = "f1080d16590d4501a4f0b832315b7f0c"
    @State private var isInitializing = false
    
    let onInitialized: () -> Void
    let onError: (String) -> Void
    
    init(onInitialized: @escaping () -> Void, onError: @escaping (String) -> Void) {
        self.onInitialized = onInitialized
        self.onError = onError
    }
    
    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                // Header
                VStack(spacing: 16) {
                    Image(systemName: "message.circle.fill")
                        .font(.system(size: 80))
                        .foregroundColor(.blue)
                    
                    Text("WotNot SDK Sample")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                    
                    Text("Enter your credentials to initialize the SDK")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                }
                .padding(.top, 40)
                
                // Input Fields
                VStack(spacing: 20) {
                    // Account ID
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Account ID")
                            .font(.headline)
                        TextField("Enter Account ID", text: $accountId)
                            .textFieldStyle(.roundedBorder)
                            .keyboardType(.numberPad)
                    }
                    
                    // Bot ID
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Bot ID")
                            .font(.headline)
                        TextField("Enter Bot ID", text: $botId)
                            .textFieldStyle(.roundedBorder)
                            .keyboardType(.numberPad)
                    }
                    
                    // Account Key
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Account Key")
                            .font(.headline)
                        TextField("Enter Account Key", text: $accountKey)
                            .textFieldStyle(.roundedBorder)
                    }
                    
                    // Visitor Key
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Visitor Key")
                            .font(.headline)
                        TextField("Enter Visitor Key", text: $visitorKey)
                            .textFieldStyle(.roundedBorder)
                    }
                }
                .padding(.horizontal)
                
                // Initialize/Re-initialize Button
                Button(action: initializeSDK) {
                    HStack {
                        if isInitializing {
                            ProgressView()
                                .scaleEffect(0.8)
                                .foregroundColor(.white)
                        }
                        
                        Text(isInitializing ? "Initializing..." : (wn.isSDKInitialized() ? "Re-initialize SDK" : "Initialize SDK"))
                            .fontWeight(.semibold)
                    }
                    .foregroundColor(wn.getTheme()?.white ?? Color.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(isValidInput ? (wn.getTheme()?.accentPrimary ?? Color.blue) : (wn.getTheme()?.gray10 ?? Color.gray))
                    .cornerRadius(12)
                }
                .disabled(!isValidInput || isInitializing)
                .padding(.horizontal)
                
                // SDK Status
                if wn.isSDKInitialized() {
                    VStack(spacing: 12) {
                        StatusRow(
                            title: "SDK Status",
                            status: wn.initializationStatus.description,
                            isSuccess: true
                        )
                        
                        StatusRow(
                            title: "Validation Status",
                            status: wn.validationStatus.description,
                            isSuccess: wn.isBotValidated()
                        )
                    }
                    .padding(.horizontal)
                }
                
                Spacer()
            }
            .padding()
        }
        .navigationTitle("SDK Setup")
        .navigationBarTitleDisplayMode(.inline)
    }
    
    private var isValidInput: Bool {
        !accountId.isEmpty && !botId.isEmpty && !accountKey.isEmpty && !visitorKey.isEmpty
    }
    
    private func initializeSDK() {
        guard isValidInput else {
            onError("Please fill all required fields")
            return
        }
        
        isInitializing = true
        
        Task {
            do {
                // Reset SDK if already initialized to allow re-initialization with new credentials
                if wn.isSDKInitialized() {
                    wn.reset()
                }
                
                let config = WidgetConfig(
                    botId: botId,
                    visitorKey: visitorKey,
                    accountKey: accountKey,
                    accountId: accountId,
                    isMessageAvatarVisible: true,
                    isHeaderVisible: true
                )
                
                try await wn.initialize(config: config)
                
                // Set custom theme
                let customTheme = WidgetTheme(
                    accentPrimary: Color(red: 0/255, green: 117/255, blue: 255/255),
                    userMessageTextColor: Color.white,
                    accentSecondary: Color(red: 212/255, green: 227/255, blue: 255/255),
                    botMessageBackgroundColor: Color(red: 242/255, green: 245/255, blue: 248/255),
                    botMessageTextColor: Color(red: 28/255, green: 28/255, blue: 30/255)
                )
                
                try wn.setTheme(customTheme)
                
                await MainActor.run {
                    isInitializing = false
                    onInitialized()
                }
                
            } catch {
                await MainActor.run {
                    isInitializing = false
                    onError("Failed to initialize SDK: \(error.localizedDescription)")
                }
            }
        }
    }
}

struct StatusRow: View {
    let title: String
    let status: String
    let isSuccess: Bool
    
    var body: some View {
        HStack {
            Text(title)
                .fontWeight(.medium)
            Spacer()
            Text(status)
                .foregroundColor(.secondary)
            Image(systemName: isSuccess ? "checkmark.circle.fill" : "xmark.circle.fill")
                .foregroundColor(isSuccess ? .green : .red)
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
}

extension InitializationStatus {
    var description: String {
        switch self {
        case .notInitialized:
            return "Not Initialized"
        case .initialized:
            return "Initialized"
        case .initializationFailed(let error):
            return "Failed: \(error)"
        @unknown default:
            return "Unknown"
        }
    }
}

extension ValidationStatus {
    var description: String {
        switch self {
        case .notValidated:
            return "Not Validated"
        case .validating:
            return "Validating..."
        case .validated:
            return "Validated"
        case .validationFailed(let error):
            return "Failed: \(error)"
        @unknown default:
            return "Unknown"
        }
    }
}

