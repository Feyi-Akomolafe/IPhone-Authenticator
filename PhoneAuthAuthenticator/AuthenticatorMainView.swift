//
//  AuthenticatorMainView.swift
//  PhoneAuthAuthenticator
//
//  Created by Feyi Akomolafe on 2026-02-01.
//

import SwiftUI
import LocalAuthentication
import PhoneAuthShared

struct AuthenticatorMainView: View {
    // Secret is stored in Keychain (single-account MVP)
    @State private var secretBase32: String? = KeychainStore.load()

    @State private var code: String = "------"
    @State private var secondsLeft: Int = 0

    @State private var isUnlocked = false
    @State private var status: String = "Locked"

    private let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()

    var body: some View {
        Form {
            Section(header: Text("App Lock")) {
                Text(isUnlocked ? "Unlocked" : "Locked")
                    .font(.footnote)

                Button(isUnlocked ? "Unlocked" : "Unlock with Face ID") {
                    Task { await unlockWithFaceID() }
                }
                .disabled(isUnlocked)
            }

            // Production behavior:
            // - Show "Accounts" only if a real account exists (secret in Keychain)
            // - No hardcoded dummy name/email
            if secretBase32 == nil {
                Section(header: Text("Accounts")) {
                    Text("No accounts added yet.")
                        .foregroundStyle(.secondary)
                }
            } else {
                Section(header: Text("Accounts")) {
                    HStack(spacing: 12) {
                        Image(systemName: "person.crop.circle")
                            .font(.system(size: 34))
                            .foregroundStyle(.gray)

                        VStack(alignment: .leading, spacing: 4) {
                            Text("Account")
                                .font(.headline)
                            Text("Time-based one-time password")
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                        }

                        Spacer()

                        VStack(alignment: .trailing, spacing: 4) {
                            Text(isUnlocked ? codeGrouped(code) : "••• •••")
                                .font(.system(size: 28, weight: .bold, design: .monospaced))
                                .foregroundStyle(.blue)

                            Text(isUnlocked ? "\(secondsLeft)s" : "")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                    }
                    .padding(.vertical, 6)
                }
            }

            // Manage / reset (keep for now; remove before App Store if you want)
            Section(header: Text("Manage")) {
                Button("Clear Enrollment") {
                    KeychainStore.delete()
                    secretBase32 = nil
                    code = "------"
                    status = "Cleared"
                }
                .foregroundStyle(.red)
            }

            Section(header: Text("Status")) {
                Text(status).font(.footnote)
                Text(secretBase32 == nil ? "No account enrolled." : "Account enrolled.")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }
        }
        .onAppear { refreshCode() }
        .onReceive(timer) { _ in
            if isUnlocked { refreshCode() }
        }
    }

    private func codeGrouped(_ raw: String) -> String {
        guard raw.count == 6 else { return raw }
        let a = raw.prefix(3)
        let b = raw.suffix(3)
        return "\(a) \(b)"
    }

    private func refreshCode() {
        secondsLeft = TOTP.secondsRemaining()
        guard let secret = secretBase32 else {
            code = "------"
            return
        }
        code = TOTP.generate(secretBase32: secret) ?? "------"
    }

    private func unlockWithFaceID() async {
        let context = LAContext()
        var err: NSError?

        guard context.canEvaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, error: &err) else {
            status = "Face ID unavailable"
            return
        }

        do {
            let ok = try await context.evaluatePolicy(
                .deviceOwnerAuthenticationWithBiometrics,
                localizedReason: "View your authenticator codes"
            )
            if ok {
                isUnlocked = true
                status = "Unlocked"
                refreshCode()
            }
        } catch {
            status = "Face ID failed"
        }
    }
}
