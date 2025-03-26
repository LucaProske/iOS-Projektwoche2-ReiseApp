//
//  Traveller.swift
//  Reiseapp
//
//  Created by Dietmar Otto on 24.03.25.
//


import Foundation
import SwiftData

@Model
class Traveler: Identifiable {
    @Attribute(.unique) public var id: UUID = UUID()
    var firstName: String
    var lastName: String
    var age: Int

    init(firstName: String, lastName: String, age: Int) {
        self.firstName = firstName
        self.lastName = lastName
        self.age = age
    }
}
