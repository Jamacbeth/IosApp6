//
//  EmployeeService.swift
//  ios_assignment8
//
//  Created by Jake on 2026-07-16
//

import FirebaseFirestore

class EmployeeService {
    private let db = Firestore.firestore()

    // Fallback local sample data (used when Firebase is missing or empty)
    func loadLocalSampleEmployees() -> [Employee] {
        return [
            Employee(id: "1", name: "Alice", scheduledStart: "08:00"),
            Employee(id: "2", name: "Brian", scheduledStart: "09:00"),
            Employee(id: "3", name: "Carla", scheduledStart: "10:00"),
            Employee(id: "4", name: "David", scheduledStart: "07:30"),
            Employee(id: "5", name: "Emily", scheduledStart: "11:00"),
            Employee(id: "6", name: "Frank", scheduledStart: "12:00")
        ]
    }

    // Fetch employees from Firebase, fallback to local sample data if Firebase fails OR is empty
    func fetchEmployees(completion: @escaping ([Employee]) -> Void) {
        db.collection("employees").getDocuments { snapshot, error in

            // If Firebase errors → use local sample data
            if let error = error {
                print("Firebase error: \(error.localizedDescription)")
                completion(self.loadLocalSampleEmployees())
                return
            }

            // If Firebase returns documents → decode them
            if let snapshot = snapshot {
                let employees = snapshot.documents.compactMap {
                    try? $0.data(as: Employee.self)
                }

                // If Firebase has ZERO employees → use local sample data
                if employees.isEmpty {
                    completion(self.loadLocalSampleEmployees())
                } else {
                    completion(employees)
                }

                return
            }

            // If snapshot is nil → fallback
            completion(self.loadLocalSampleEmployees())
        }
    }

    func addEmployee(name: String, scheduledStart: String) {
        db.collection("employees").addDocument(data: [
            "name": name,
            "scheduledStart": scheduledStart
        ])
    }
}
