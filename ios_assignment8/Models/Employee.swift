//
//  Employee.swift
//  ios_assignment8
//
//  Created by Jake on 2026-07-15.
//

import Foundation
import FirebaseFirestore

struct Employee: Identifiable, Codable {
    @DocumentID var id: String?
    var name: String
    var scheduledStart: String
}
