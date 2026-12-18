import SwiftUI
import NoctaCore

@main
struct NoctaApp: App {
    @StateObject private var runtime = NoctaRuntime()

    var body: some Scene {
        WindowGroup {
            RootView()
                .environmentObject(runtime)
                .environmentObject(runtime.account)
                .environmentObject(runtime.gifts)
                .environmentObject(runtime.badges)
                .environmentObject(runtime.banners)
                .preferredColorScheme(.dark)
        }
    }
}
