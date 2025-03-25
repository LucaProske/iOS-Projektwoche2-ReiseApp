//
//  Weather.swift
//  Reiseapp
//
//  Created by Dietmar Otto on 24.03.25.
//

import Foundation
struct WeatherResponse: Codable {
    let coord: Coord
    let weather: [Weather]
    let main: Main
}

struct Coord: Codable {
    let lon: Double
    let lat: Double
}

struct Weather: Codable, Identifiable {
    let id: Int
    let main: String
    let description: String
    let icon: String
}
struct Main: Codable {
    let temprature: Double
}
