import SwiftUI

@main
struct AvizHelloApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}

struct ContentView: View {
    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: "hand.wave.fill")
                .font(.system(size: 64))
                .foregroundColor(.blue)
            Text("Hello, World")
                .font(.largeTitle)
                .bold()
            Text("Aviz Hello")
                .foregroundColor(.secondary)
        }
        .padding()
    }
}
