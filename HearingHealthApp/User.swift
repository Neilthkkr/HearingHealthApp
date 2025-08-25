//
//  User.swift
//  HearingHealthApp
//
//  Created by Neil Thakkar on 26/01/2025.
//

import SwiftUI
import FirebaseFirestore
import Foundation

struct User: Encodable,Identifiable,Decodable {
    var id: String?
    var FirstName: String
    var LastName: String
    var userUID: String
    var userEmail: String
    
    enum CodingKeys: String, CodingKey {
        case id
        case FirstName
        case LastName
        case userUID
        case userEmail
    }
    
}
