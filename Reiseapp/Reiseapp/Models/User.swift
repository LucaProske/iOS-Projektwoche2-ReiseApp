//
//  User.swift
//  Reiseapp
//
//  Created by Dietmar Otto on 24.03.25.
//

//MARK:
// Email
// Password
// Darkmode
// Bevorzugter Flughafen
// Datenfreigabe (Cookies)
import Foundation

struct User {
    var email: String = "testuser@mail.com"
    var password: String = "test123"
    var darkmode: Bool = false
    var travelStartPoint: String = ""
    var dataRelease: Bool = false
}
