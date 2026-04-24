//
//  AuthenticatorTabView.swift
//  PhoneAuthAuthenticator
//
//  Created by Feyi Akomolafe on 2026-02-01.
//

import SwiftUI
import LocalAuthentication

struct AuthenticatorTabView: View {
    @State private var showAddAccount = false
    @State private var showScan = false

    var body: some View {
        NavigationStack {
            AuthenticatorMainView()
                .navigationTitle("Authenticator")
                .toolbar {
                    ToolbarItem(placement: .navigationBarTrailing) {
                        Button {
                            showAddAccount = true
                        } label: {
                            Image(systemName: "plus")
                        }
                        .accessibilityLabel("Add account")
                    }
                }
                // Floating QR button (bottom-right)
                .overlay(alignment: .bottomTrailing) {
                    Button {
                        showScan = true
                    } label: {
                        Image(systemName: "qrcode.viewfinder")
                            .font(.system(size: 22, weight: .semibold))
                            .foregroundStyle(.white)
                            .padding(18)
                            .background(Circle().fill(Color.blue))
                            .shadow(radius: 6)
                    }
                    .padding(.trailing, 20)
                    .padding(.bottom, 20)
                    .accessibilityLabel("Scan QR code")
                }
                .sheet(isPresented: $showAddAccount) {
                    AddAccountView()
                }
                .sheet(isPresented: $showScan) {
                    ScanQRCodeView()
                }
        }
    }
}
