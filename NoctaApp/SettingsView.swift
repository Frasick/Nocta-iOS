import NoctaCore
import SwiftUI

struct SettingsView: View {
    @EnvironmentObject private var account: NoctaAccountStore
    @EnvironmentObject private var runtime: NoctaRuntime

    var body: some View {
        NavigationStack {
            ZStack {
                NoctaBackground()
                List {
                    Section("Аккаунт") {
                        HStack {
                            Image(systemName: "person.crop.circle.fill")
                                .font(.title2)
                                .foregroundStyle(NoctaTheme.accent)
                            VStack(alignment: .leading, spacing: 2) {
                                Text(account.name.isEmpty ? "Без имени" : account.name)
                                    .font(.headline)
                                Text(account.id > 0 ? String(account.id) : "ID не указан")
                                    .font(.caption.monospaced())
                                    .foregroundStyle(NoctaTheme.muted)
                            }
                        }
                        TextField("Telegram ID", text: Binding(
                            get: { String(account.id) },
                            set: { account.id = Int64($0) ?? 0 }
                        ))
                        .keyboardType(.numberPad)
                        TextField("Имя", text: $account.name)
                        TextField("Username", text: $account.username)
                            .textInputAutocapitalization(.never)
                            .autocorrectionDisabled()
                        Text("В полной интеграции с Telegram эти поля берутся из активного аккаунта.")
                            .font(.caption)
                            .foregroundStyle(NoctaTheme.muted)
                    }

                    Section("Nocta") {
                        NavigationLink {
                            TranscriptionView()
                        } label: {
                            Label("Локальная транскрипция", systemImage: "waveform")
                        }
                        NavigationLink {
                            EffectsView()
                        } label: {
                            Label("Эффекты и Soundpad", systemImage: "sparkles")
                        }
                    }

                    Section("Ссылки") {
                        Link(destination: NoctaConfig.github) {
                            HStack(spacing: 12) {
                                Image(systemName: "chevron.left.forwardslash.chevron.right")
                                    .frame(width: 30, height: 30)
                                    .background(RoundedRectangle(cornerRadius: 8).fill(Color.white.opacity(0.08)))
                                VStack(alignment: .leading, spacing: 2) {
                                    Text("GitHub")
                                    Text("Frasick/Nocta")
                                        .font(.caption)
                                        .foregroundStyle(NoctaTheme.muted)
                                }
                            }
                        }
                        Link(destination: NoctaConfig.telegramChannel) {
                            HStack(spacing: 12) {
                                ZStack {
                                    RoundedRectangle(cornerRadius: 8, style: .continuous)
                                        .fill(NoctaTheme.red)
                                        .frame(width: 30, height: 30)
                                    Image(systemName: "cat.fill")
                                        .font(.system(size: 16, weight: .bold))
                                        .foregroundStyle(.white)
                                }
                                VStack(alignment: .leading, spacing: 2) {
                                    Text("Telegram")
                                    Text("@NoctaTelegram")
                                        .font(.caption)
                                        .foregroundStyle(NoctaTheme.muted)
                                }
                            }
                        }
                    }

                    Section("Диагностика") {
                        Text(runtime.diagnosticsText)
                            .font(.caption.monospaced())
                            .textSelection(.enabled)
                    }

                    Section {
                        Text("Nocta iOS 0.1.0 • база для переноса функций")
                            .font(.caption)
                            .foregroundStyle(NoctaTheme.muted)
                    }
                }
                .scrollContentBackground(.hidden)
            }
            .navigationTitle("Настройки")
            .onChange(of: account.id) { _ in runtime.applyAccount() }
            .onChange(of: account.name) { _ in runtime.applyAccount() }
            .onChange(of: account.username) { _ in runtime.applyAccount() }
        }
    }
}
