//
//  ContentView.swift
//  lab4_mobile_app
//
//  Created by User on 08.03.2026.
//

import SwiftUI

struct ContentView: View {
    @State private var questionIndex = 0
    @State private var currentAnswers: [String]
    @State private var isSurveyCompleted = false
    @State private var surveyHistory: [SurveySession] = []
    @State private var statusMessage = ""
    @State private var showHistory = false

    private let storage = SurveyStorage()

    private let questions = [
        "Як ви оцінюєте якість інтерфейсу застосунку?",
        "Що можна покращити у функціоналі?",
        "Чи зручно користуватися застосунком щодня?"
    ]

    init() {
        _currentAnswers = State(initialValue: Array(repeating: "", count: questions.count))
    }

    var body: some View {
        NavigationStack {
            VStack(alignment: .leading, spacing: 16) {
                Text("Форма опитування")
                    .font(.title2)
                    .fontWeight(.semibold)

                if !isSurveyCompleted {
                    Text("Питання \(questionIndex + 1) з \(questions.count)")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)

                    Text(questions[questionIndex])
                        .font(.headline)

                    TextField("Введіть вашу відповідь", text: answerBinding(for: questionIndex), axis: .vertical)
                        .lineLimit(3...6)
                        .padding(10)
                        .background(Color(.secondarySystemBackground))
                        .clipShape(RoundedRectangle(cornerRadius: 10))

                    HStack(spacing: 12) {
                        Button("Назад") {
                            if questionIndex > 0 {
                                questionIndex -= 1
                            }
                        }
                        .buttonStyle(.bordered)
                        .disabled(questionIndex == 0)

                        Button(questionIndex == questions.count - 1 ? "Завершити тест" : "Далі") {
                            moveToNextStep()
                        }
                        .buttonStyle(.borderedProminent)
                    }
                } else {
                    Text("Тест завершено")
                        .font(.headline)

                    Text("Перегляд відповідей:")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)

                    ScrollView {
                        VStack(alignment: .leading, spacing: 8) {
                            ForEach(Array(questions.enumerated()), id: \.offset) { index, question in
                                VStack(alignment: .leading, spacing: 4) {
                                    Text("\(index + 1). \(question)")
                                        .font(.subheadline)
                                        .fontWeight(.medium)
                                    Text(currentAnswers[index])
                                        .frame(maxWidth: .infinity, alignment: .leading)
                                }
                                .padding(10)
                                .background(Color(.secondarySystemBackground))
                                .clipShape(RoundedRectangle(cornerRadius: 8))
                            }
                        }
                    }

                    Button("Нове опитування") {
                        resetSurvey()
                    }
                    .buttonStyle(.borderedProminent)
                }

                if !statusMessage.isEmpty {
                    Text(statusMessage)
                        .font(.footnote)
                        .foregroundStyle(.green)
                }

                Divider()

                Button("Переглянути всі опитування (\(surveyHistory.count))") {
                    showHistory = true
                }
                .buttonStyle(.bordered)
                .disabled(surveyHistory.isEmpty)

                if let historyURL = historyFileURL(), !surveyHistory.isEmpty {
                    ShareLink(item: historyURL) {
                        Label("Експортувати файл опитувань", systemImage: "square.and.arrow.up")
                    }
                    .font(.subheadline)
                }

                Spacer()
            }
            .padding()
            .navigationTitle("Lab 4 - Variant 1")
            .onAppear {
                loadSurveyHistory()
            }
            .sheet(isPresented: $showHistory) {
                SurveyHistoryView(sessions: surveyHistory)
            }
        }
    }

    private func answerBinding(for index: Int) -> Binding<String> {
        Binding(
            get: { currentAnswers[index] },
            set: { currentAnswers[index] = $0 }
        )
    }

    private func moveToNextStep() {
        let trimmedAnswer = currentAnswers[questionIndex].trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmedAnswer.isEmpty else {
            statusMessage = "Заповніть відповідь перед переходом далі."
            return
        }

        statusMessage = ""

        if questionIndex < questions.count - 1 {
            questionIndex += 1
        } else {
            finishSurvey()
        }
    }

    private func finishSurvey() {
        guard currentAnswers.allSatisfy({ !$0.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty }) else {
            statusMessage = "Для завершення заповніть відповіді на всі питання."
            return
        }

        let session = SurveySession(
            id: UUID(),
            completedAt: Date(),
            questions: questions,
            answers: currentAnswers
        )

        do {
            surveyHistory.append(session)
            try storage.saveSurveyHistory(surveyHistory)
            isSurveyCompleted = true
            statusMessage = "Опитування завершено та збережено у SurveyHistory.json"
        } catch {
            surveyHistory.removeAll { $0.id == session.id }
            statusMessage = "Помилка збереження: \(error.localizedDescription)"
        }
    }

    private func resetSurvey() {
        questionIndex = 0
        currentAnswers = Array(repeating: "", count: questions.count)
        isSurveyCompleted = false
        statusMessage = ""
    }

    private func historyFileURL() -> URL? {
        try? storage.historyFileURL()
    }

    private func loadSurveyHistory() {
        do {
            surveyHistory = try storage.loadSurveyHistory()
        } catch {
            surveyHistory = []
            statusMessage = "Не вдалося прочитати історію: \(error.localizedDescription)"
        }
    }
}

#Preview {
    ContentView()
}
