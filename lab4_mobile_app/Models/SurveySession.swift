//
//  SurveySession.swift
//  lab4_mobile_app
//

import Foundation

struct SurveySession: Identifiable, Codable {
    let id: UUID
    let completedAt: Date
    let questions: [String]
    let answers: [String]
}
