//
//  HTTPError.swift
//  Quotely
//
//  Created by Pascal Frerks on 13.03.25.
//

enum HTTPError: Error {
    case invalidURL, fetchFailed, noWeatherFound
    
    var message: String {
        switch self {
        case .invalidURL: "Die URL ist ungültig"
        case .fetchFailed: "Laden ist fehlgeschlagen"
        case .noWeatherFound: "Keine Daten für den angegebenen Ort gefunden"
        }
    }
}
