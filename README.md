# lab4_ios

SwiftUI-застосунок для лабораторної роботи №4: багатокрокова форма опитування з локальним збереженням історії у JSON.

## Що робить застосунок
- Показує 3 послідовні питання опитування.
- Дозволяє переходити між кроками кнопками `Назад` / `Далі`.
- Перевіряє, що відповідь не порожня перед переходом далі.
- Після завершення зберігає результат сесії (дата, питання, відповіді) у файл `SurveyHistory.json`.
- Відображає історію всіх збережених опитувань.
- Підтримує експорт файлу історії через `ShareLink`.

## Технології
- `SwiftUI` для інтерфейсу.
- `Foundation` для роботи з файлами та JSON.
- Локальне збереження у `Documents` директорії застосунку.

## Структура проєкту
- `lab4_mobile_app/lab4_mobile_app/lab4_mobile_appApp.swift` - точка входу застосунку.
- `lab4_mobile_app/lab4_mobile_app/ContentView.swift` - основний екран опитування.
- `lab4_mobile_app/lab4_mobile_app/Models/SurveySession.swift` - модель однієї сесії опитування.
- `lab4_mobile_app/lab4_mobile_app/Services/SurveyStorage.swift` - читання/запис `SurveyHistory.json`.
- `lab4_mobile_app/lab4_mobile_app/Views/SurveyHistoryView.swift` - екран історії сесій.
- `lab4_mobile_app/lab4_mobile_appTests` - unit тести.
- `lab4_mobile_app/lab4_mobile_appUITests` - UI тести.

## Формат збережених даних
Кожна сесія містить:
- `id: UUID`
- `completedAt: Date`
- `questions: [String]`
- `answers: [String]`

## Запуск
1. Відкрити `lab4_mobile_app/lab4_mobile_app.xcodeproj` в Xcode.
2. Обрати схему `lab4_mobile_app`.
3. Обрати симулятор iOS.
4. Натиснути `Run` (`Cmd + R`).

## Тести
- Запуск усіх тестів: `Cmd + U` в Xcode.

## Автор
- Yaroslav Ishchyk
