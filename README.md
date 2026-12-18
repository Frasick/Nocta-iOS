# Nocta iOS

Репозиторий для переноса функций Nocta на iOS. Android-версия остаётся источником форматов, каталога подарков, бейджей и relay-протокола.

## Что уже есть

• Совместимый каталог из 30 подарков с реальными Telegram gift ID
• Модели `nocta_gifts.json` и `nocta_badges.json` с чтением и записью
• Отправка подарков через тот же ntfy relay, что и Android
• Очередь отправки: подарок не удаляется, пока не появится в общем JSON
• Синхронизация подарков и бейджей через ntfy push и периодический refresh
• Публикация бейджей владельцем через GitHub API, токен только в Keychain
• Бейджи с текстом и цветом, локальные и удалённые
• Баннеры профиля через ntfy и GitHub
• Локальная расшифровка речи на Apple Speech, русский по умолчанию
• SwiftUI-экран подарков, бейджей, эффектов, настроек и диагностики
• Ссылки GitHub и Telegram с красной иконкой кота
• Unit-тесты ядра и CI для macOS

## Чего пока нет

• Полноценного Telegram-клиента на iOS: это оболочка и совместимое ядро, а не форк Telegram-iOS
• Полного переноса Metal-эффектов, круглого видео, музыки и Soundpad
• Vosk-модели на 46 МБ: сейчас используется системное локальное распознавание Apple
• Автоматической публикации без токена: обычным пользователям токен не нужен
• Иконки приложения: в Assets лежит пустой AppIcon, его нужно заменить

## Сборка

Нужен macOS с Xcode 15+.

~~~bash
brew install xcodegen
xcodegen generate
open Nocta.xcodeproj
~~~

Проверка ядра:

~~~bash
swift test --package-path NoctaCore
~~~

## Структура

• `NoctaCore` — Swift Package: модели, GitHub/ntfy, stores, sync, транскрипция
• `NoctaApp` — SwiftUI-приложение и экраны
• `project.yml` — проект для XcodeGen
• `docs/PORTING.md` — план переноса функций
• `.github/workflows/ios.yml` — сборка и тесты

## Совместимость

iOS-клиент использует те же публичные топики ntfy и те же файлы в `Frasick/Nocta`. Подарки, отправленные с Android, должны появляться на iOS, и наоборот. GitHub-токен в приложение не встраивается.

## Ссылки

• GitHub: https://github.com/Frasick/Nocta
• Telegram: https://t.me/NoctaTelegram
