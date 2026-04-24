//
//  AddAccountView.swift
//  PhoneAuthAuthenticator
//
//  Created by Feyi Akomolafe on 2026-02-01.
//

import SwiftUI

struct AddAccountView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var selectedAccountType: AccountType? = nil

    var body: some View {
        NavigationStack {
            List {
                Section {
                    accountRow(.personal)
                    accountRow(.workSchool)
                    accountRow(.other)
                } header: {
                    Text("What kind of account are you adding?")
                }
            }
            .navigationTitle("Add account")
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Back") { dismiss() }
                }
            }
            // Microsoft Authenticator style action sheet
            .confirmationDialog(
                selectedAccountType?.dialogTitle ?? "",
                isPresented: Binding(
                    get: { selectedAccountType != nil },
                    set: { if !$0 { selectedAccountType = nil } }
                ),
                titleVisibility: .visible
            ) {
                Button("Scan QR code") {
                    // Hook this to your ScanQRCodeView later
                    print("Scan QR for \(selectedAccountType?.dialogTitle ?? "")")
                    selectedAccountType = nil
                }

                Button("Sign in") {
                    // Hook this to your sign-in/enroll flow later
                    print("Sign in for \(selectedAccountType?.dialogTitle ?? "")")
                    selectedAccountType = nil
                }

                Button("Cancel", role: .cancel) {
                    selectedAccountType = nil
                }
            }
        }
    }

    private func accountRow(_ type: AccountType) -> some View {
        Button {
            selectedAccountType = type
        } label: {
            HStack(spacing: 12) {
                type.icon
                Text(type.listTitle)
                Spacer()
                Image(systemName: "chevron.right")
                    .foregroundStyle(.secondary)
            }
        }
    }
}

enum AccountType {
    case personal
    case workSchool
    case other

    var listTitle: String {
        switch self {
        case .personal:
            return "Personal account"
        case .workSchool:
            return "Work or school account"
        case .other:
            return "Other (Google, Facebook, etc.)"
        }
    }

    var dialogTitle: String {
        switch self {
        case .personal:
            return "Add personal account"
        case .workSchool:
            return "Add work or school account"
        case .other:
            return "Add other account"
        }
    }

    @ViewBuilder
    var icon: some View {
        switch self {
        case .personal, .workSchool:
            Image(systemName: "square.grid.2x2.fill")
                .foregroundStyle(.blue)
        case .workSchool:
            Image(systemName: "briefcase.fill")
                .foregroundStyle(.blue)
        case .other:
            Image(systemName: "person.crop.circle")
                .foregroundStyle(.gray)
        }
    }
}

