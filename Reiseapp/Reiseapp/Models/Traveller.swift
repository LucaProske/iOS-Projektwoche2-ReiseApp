//
//  Traveller.swift
//  Reiseapp
//
//  Created by Dietmar Otto on 24.03.25.
//


import Foundation

struct Traveler: Identifiable {
    var id = UUID()
    var firstName: String
    var lastName: String
    var age: Int?
}
