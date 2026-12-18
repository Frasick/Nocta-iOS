import NoctaCore
import SwiftUI

struct BadgesView: View {
    @EnvironmentObject private var account: NoctaAccountStore
    @EnvironmentObject private var badges: NoctaBadgeStore

    @State private var editing: NoctaBadge?
    @State private var token = NoctaKeychain.string(for: "vipGithubToken") ?? ""
    @State private var message: String?
    @State private var publishing = false

    var body: some View {
        NavigationStack {
            ZStack {
                NoctaBackground()
                List {
                    Section("Все бейджи") {
                        if badges.all.isEmpty {
                            Text("Бейджей пока нет")
                                .foregroundStyle(NoctaTheme.muted)
                        }
                        ForEach(badges.all) { badge in
                            HStack(spacing: 12) {
                                NoctaBadgePill(badge: badge)
                                VStack(alignment: .leading, spacing: 2) {
                                    Text(badge.label).font(.headline)
                                    Text(String(badge.userID))
                                        .font(.caption.monospaced())
                                        .foregroundStyle(NoctaTheme.muted)
                                }
                                Spacer()
                                Button {
                                    editing = badge
                                } label: {
                                    Image(systemName: "pencil")
                                }
                            }
                        }
                    }

                    Section {
                        Button {
                            editing = NoctaBadge(
                                userID: 0,
                                label: "VIP",
                                backgroundHex: NoctaBadgePresets.all[0].background,
                                foregroundHex: NoctaBadgePresets.all[0].foreground
                            )
                        } label: {
                            Label("Добавить бейдж", systemImage: "plus.circle.fill")
                        }
                    }

                    if account.id == NoctaConfig.adminID {
                        Section("Админ") {
                            SecureField("GitHub token", text: $token)
                                .textInputAutocapitalization(.never)
                                .autocorrectionDisabled()
                            Button("Сохранить токен в Keychain") {
                                NoctaKeychain.set(token, for: "vipGithubToken")
                                message = "Токен сохранён только в Keychain"
                            }
                            Button {
                                publish()
                            } label: {
                                HStack {
                                    if publishing { ProgressView() }
                                    Text(publishing ? "Публикация..." : "Опубликовать бейджи")
                                }
                            }
                            .disabled(publishing || token.trimmingCharacters(in: .whitespaces).isEmpty)
                            Text("Токен нужен только владельцу для публикации. В клиент он не встраивается.")
                                .font(.caption)
                                .foregroundStyle(NoctaTheme.muted)
                        }
                    }
                }
                .scrollContentBackground(.hidden)
            }
            .navigationTitle("Бейджи")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        Task { await badges.refresh(force: true) }
                    } label: {
                        Image(systemName: "arrow.clockwise")
                    }
                }
            }
            .sheet(item: $editing) { badge in
                BadgeEditor(badge: badge) { updated in
                    badges.save(updated)
                    editing = nil
                }
            }
            .alert("Nocta", isPresented: Binding(
                get: { message != nil },
                set: { if !$0 { message = nil } }
            )) {
                Button("OK") { message = nil }
            } message: {
                Text(message ?? "")
            }
        }
    }

    private func publish() {
        publishing = true
        Task {
            let error = await badges.publish(token: token)
            publishing = false
            message = error ?? "Бейджи опубликованы"
        }
    }
}

private struct BadgeEditor: View {
    @Environment(\.dismiss) private var dismiss
    let original: NoctaBadge
    let onSave: (NoctaBadge) -> Void

    @State private var idText: String
    @State private var label: String
    @State private var preset: Int

    init(badge: NoctaBadge, onSave: @escaping (NoctaBadge) -> Void) {
        self.original = badge
        self.onSave = onSave
        _idText = State(initialValue: badge.userID > 0 ? String(badge.userID) : "")
        _label = State(initialValue: badge.label)
        _preset = State(initialValue: NoctaBadgePresets.all.firstIndex {
            $0.background == badge.backgroundHex && $0.foreground == badge.foregroundHex
        } ?? 0)
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("Бейдж") {
                    TextField("Telegram ID", text: $idText)
                        .keyboardType(.numberPad)
                    TextField("Текст", text: $label)
                }
                Section("Цвет") {
                    ForEach(0..<NoctaBadgePresets.all.count, id: \.self) { index in
                        let item = NoctaBadgePresets.all[index]
                        Button {
                            preset = index
                        } label: {
                            HStack(spacing: 12) {
                                Circle()
                                    .fill(Color(noctaHex: item.background))
                                    .frame(width: 26, height: 26)
                                    .overlay(Circle().stroke(Color.white.opacity(0.25), lineWidth: 1))
                                Text("Пресет \(index + 1)")
                                    .foregroundStyle(.primary)
                                Spacer()
                                if preset == index {
                                    Image(systemName: "checkmark.circle.fill")
                                        .foregroundStyle(NoctaTheme.accent)
                                }
                            }
                        }
                    }
                }
            }
            .navigationTitle("Редактор бейджа")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Отмена") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Готово") { save() }
                }
            }
        }
    }

    private func save() {
        guard let id = Int64(idText.trimmingCharacters(in: .whitespaces)), id > 0 else { return }
        let cleanLabel = label.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !cleanLabel.isEmpty else { return }
        let item = NoctaBadgePresets.all[preset]
        onSave(NoctaBadge(
            userID: id,
            label: cleanLabel,
            backgroundHex: item.background,
            foregroundHex: item.foreground
        ))
        dismiss()
    }
}
