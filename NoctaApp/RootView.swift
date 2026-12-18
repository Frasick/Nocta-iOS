import NoctaCore
import SwiftUI

struct RootView: View {
    @EnvironmentObject private var runtime: NoctaRuntime
    @EnvironmentObject private var account: NoctaAccountStore

    var body: some View {
        TabView {
            GiftsView()
                .tabItem { Label("Подарки", systemImage: "gift.fill") }
            BadgesView()
                .tabItem { Label("Бейджи", systemImage: "rosette") }
            EffectsView()
                .tabItem { Label("Эффекты", systemImage: "sparkles") }
            SettingsView()
                .tabItem { Label("Настройки", systemImage: "gearshape.fill") }
        }
        .tint(NoctaTheme.accent)
        .task { runtime.start() }
        .onChange(of: account.id) { _ in runtime.applyAccount() }
        .onChange(of: account.name) { _ in runtime.applyAccount() }
        .onChange(of: account.username) { _ in runtime.applyAccount() }
    }
}
