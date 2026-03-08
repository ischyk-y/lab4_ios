//
//  SurveyHistoryView.swift
//  lab4_mobile_app
//

import SwiftUI

struct SurveyHistoryView: View {
    let sessions: [SurveySession]

    var body: some View {
        NavigationStack {
            List {
                ForEach(Array(sessions.enumerated()), id: \.element.id) { index, session in
                    Section("Опитування #\(index + 1) - \(session.completedAt.formatted(date: .abbreviated, time: .shortened))") {
                        ForEach(Array(session.questions.enumerated()), id: \.offset) { itemIndex, question in
                            VStack(alignment: .leading, spacing: 4) {
                                Text(question)
                                    .font(.subheadline)
                                    .fontWeight(.medium)
                                Text(session.answers[itemIndex])
                                    .font(.footnote)
                                    .foregroundStyle(.secondary)
                            }
                            .padding(.vertical, 4)
                        }
                    }
                }
            }
            .navigationTitle("Всі опитування")
        }
    }
}
