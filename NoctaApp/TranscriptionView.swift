import NoctaCore
import SwiftUI

struct TranscriptionView: View {
    @StateObject private var transcriber = NoctaTranscriptionService()

    var body: some View {
        List {
            Section("Расшифровка") {
                Text(transcriber.transcript.isEmpty ? "Нажми «Начать» и говори. Текст появится здесь." : transcriber.transcript)
                    .font(.body)
                    .textSelection(.enabled)
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
            Section {
                Button {
                    if transcriber.isRecording {
                        transcriber.stop()
                    } else {
                        Task { await transcriber.start() }
                    }
                } label: {
                    Label(
                        transcriber.isRecording ? "Остановить" : "Начать",
                        systemImage: transcriber.isRecording ? "stop.circle.fill" : "mic.circle.fill"
                    )
                    .font(.headline)
                }
            } footer: {
                Text("Используется локальное распознавание Apple Speech, русский язык по умолчанию. Без AI-постобработки и без отправки на сервер.")
            }
            if let error = transcriber.errorMessage {
                Section("Ошибка") {
                    Text(error).foregroundStyle(NoctaTheme.red)
                }
            }
        }
        .navigationTitle("Транскрипция")
        .navigationBarTitleDisplayMode(.inline)
    }
}
