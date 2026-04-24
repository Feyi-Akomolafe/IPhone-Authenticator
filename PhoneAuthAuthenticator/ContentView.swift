import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            AuthenticatorTabView()
                .tabItem {
                    Image(systemName: "house.fill")
                    Text("Authenticator")
                }
        }
    }}
