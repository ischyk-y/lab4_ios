//
//  SurveyStorage.swift
//  lab4_mobile_app
//

import Foundation

struct SurveyStorage {
    private let fileName = "SurveyHistory.json"

    func historyFileURL() throws -> URL {
        try FileManager.default.url(
            for: .documentDirectory,
            in: .userDomainMask,
            appropriateFor: nil,
            create: true
        ).appendingPathComponent(fileName)
    }

    func loadSurveyHistory() throws -> [SurveySession] {
        let fileURL = try historyFileURL()
        guard FileManager.default.fileExists(atPath: fileURL.path) else {
            return []
        }

        let data = try Data(contentsOf: fileURL)
        return try JSONDecoder().decode([SurveySession].self, from: data)
    }

    func saveSurveyHistory(_ sessions: [SurveySession]) throws {
        let fileURL = try historyFileURL()
        let encoder = JSONEncoder()
        encoder.outputFormatting = [.prettyPrinted, .sortedKeys]
        let data = try encoder.encode(sessions)
        try data.write(to: fileURL, options: .atomic)
    }
}
