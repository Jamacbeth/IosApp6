//
//  Shift.swift
//  ios_assignment8
//
//  Created by Jake on 2026-07-15.
//

import Foundation
import FirebaseFirestore

struct Shift: Identifiable, Codable {
    @DocumentID var id: String?
    var date: String
    var start: String
    var end: String
    var clockIn: Date?
    var clockOut: Date?
    var isLate: Bool?
    
    // Optional: Helps with decoding if needed
    enum CodingKeys: String, CodingKey {
        case id
        case date, start, end, clockIn, clockOut, isLate
    }
}
