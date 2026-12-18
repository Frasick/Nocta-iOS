import SwiftUI

struct EffectsView: View {
    @AppStorage("nocta.ios.effects.round") private var roundEffects = true
    @AppStorage("nocta.ios.effects.music") private var profileMusic = false
    @AppStorage("nocta.ios.effects.soundpad") private var soundpad = false

    var body: some View {
        NavigationStack {
            ZStack {
                NoctaBackground()
                List {
                    Section("Оформление") {
                        Toggle("Круглые эффекты", isOn: $roundEffects)
                        Toggle("Музыка в профиле", isOn: $profileMusic)
                        Toggle("Soundpad", isOn: $soundpad)
                    }
                    Section("Перенос с Android") {
                        Text("Базовые переключатели уже есть. Metal-эффекты, круглое видео и Soundpad будут перенесены отдельными модулями.")
                            .font(.subheadline)
                            .foregroundStyle(NoctaTheme.muted)
                    }
                    Section {
                        ZStack {
                            RoundedRectangle(cornerRadius: 28, style: .continuous)
                                .fill(
                                    RadialGradient(
                                        colors: [NoctaTheme.accent.opacity(0.75), NoctaTheme.background],
                                        center: .center,
                                        startRadius: 4,
                                        endRadius: 180
                                    )
                                )
                                .frame(height: 180)
                            Image(systemName: "moon.stars.fill")
                                .font(.system(size: 64))
                                .foregroundStyle(NoctaTheme.gold)
                        }
                    }
                }
                .scrollContentBackground(.hidden)
            }
            .navigationTitle("Эффекты")
        }
    }
}
