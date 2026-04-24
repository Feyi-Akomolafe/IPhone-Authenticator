//
//  ScanQRCodeView.swift
//  PhoneAuthAuthenticator
//
//  Created by Feyi Akomolafe on 2026-02-01.
//

import SwiftUI

struct ScanQRCodeView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var showManual = false
    @State private var manualText = ""

    var body: some View {
        NavigationStack {
            VStack(spacing: 18) {
                Text("Scan QR code")
                    .font(.title2)
                    .bold()

                ZStack {
                    RoundedRectangle(cornerRadius: 18)
                        .fill(Color.black.opacity(0.1))
                        .frame(height: 320)

                    RoundedRectangle(cornerRadius: 18)
                        .stroke(style: StrokeStyle(lineWidth: 3, dash: [10]))
                        .foregroundStyle(.blue)
                        .padding(30)
                }

                Text("Your account provider will display a QR code")
                    .foregroundStyle(.secondary)

                Button {
                    showManual = true
                } label: {
                    Text("Enter code manually")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)

                Spacer()
            }
            .padding()
            .navigationTitle("Scan QR code")
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Back") { dismiss() }
                }
            }
            .sheet(isPresented: $showManual) {
                ManualEntryView(text: $manualText)
            }
        }
    }
}

private struct ManualEntryView: View {
    @Environment(\.dismiss) private var dismiss
    @Binding var text: String

    var body: some View {
        NavigationStack {
            Form {
                Section(header: Text("Manual entry")) {
                    TextField("", text: $text)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()
                }

                Section {
                    Button("Done") { dismiss() }
                }
            }
            .navigationTitle("Enter manually")
        }
    }
}

