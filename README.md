PhoneAuthAuthenticator (iOS)
An iOS authenticator app built with SwiftUI that generates 6-digit Time-based 
One-Time Passwords (TOTP).

Features
- Face ID–protected access
- 6-digit TOTP codes (30-second rotation)
- Add account flow (Personal, Work/School, Other)
- QR scan screen (UI)
- Manual entry
- Keychain storage

How It Works:

A secret key is stored in the iOS Keychain. A new 6-digit code is generated every 30 seconds using HMAC-SHA1. Codes are displayed after Face ID authentication.
Usage
Unlock the app using Face ID to view codes. Use the + button or QR button to add accounts. Use manual entry if needed.
Setup
Clone the repository and open the project in Xcode. Select a simulator or device and run the app.

Notes
The app is not distributed via the App Store. QR scanning requires a real device.
