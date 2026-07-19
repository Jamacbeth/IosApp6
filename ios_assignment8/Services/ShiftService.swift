//
//  ShiftService.swift
//  ios_assignment8
//
//  Created by Jake on 2026-07-16
//
import FirebaseFirestore

class ShiftService {
    private let db = Firestore.firestore()
    
    // MARK: - Sample Data (3 shifts for testing)
    func loadSampleShifts() -> [Shift] {
        let now = Date()
        return [
            Shift(
                id: "1",
                date: "2026-07-10",
                start: "08:00",
                end: "16:00",
                clockIn: now.addingTimeInterval(-86400 * 3),
                clockOut: now.addingTimeInterval(-86400 * 3 + 28800),
                isLate: false
            ),
            Shift(
                id: "2",
                date: "2026-07-11",
                start: "09:00",
                end: "17:00",
                clockIn: now.addingTimeInterval(-86400 * 2),
                clockOut: nil,
                isLate: true
            ),
            Shift(
                id: "3",
                date: "2026-07-12",
                start: "08:30",
                end: "16:30",
                clockIn: nil,
                clockOut: nil,
                isLate: false
            )
        ]
    }
    
    // MARK: - Fetch Shifts
    func fetchShifts(employeeId: String, completion: @escaping ([Shift]) -> Void) {
        db.collection("employees")
            .document(employeeId)
            .collection("shifts")
            .order(by: "clockIn", descending: true)
            .getDocuments { snapshot, error in
                
                if let error = error {
                    print("Firebase error: \(error.localizedDescription)")
                    completion(self.loadSampleShifts())
                    return
                }
                
                let shifts = snapshot?.documents.compactMap {
                    try? $0.data(as: Shift.self)
                } ?? []
                
                completion(shifts.isEmpty ? self.loadSampleShifts() : shifts)
            }
    }
    
    // MARK: - Clock In
    func clockIn(employee: Employee) {
        let now = Date()
        let dateString = formatDate(now)
        
        db.collection("employees")
            .document(employee.id!)
            .collection("shifts")
            .addDocument(data: [
                "clockIn": now,
                "clockOut": NSNull(),
                "date": dateString,
                "start": employee.scheduledStart ?? "",
                "end": "",
                "isLate": checkLate(now: now, scheduled: employee.scheduledStart ?? "")
            ])
    }
    
    // MARK: - Clock Out
    func clockOut(employeeId: String, shiftId: String) {
        let now = Date()
        
        db.collection("employees")
            .document(employeeId)
            .collection("shifts")
            .document(shiftId)
            .updateData([
                "clockOut": now
            ])
    }
    
    // MARK: - Helper Functions
    private func checkLate(now: Date, scheduled: String) -> Bool {
        let formatter = DateFormatter()
        formatter.dateFormat = "HH:mm"
        
        guard let scheduledDate = formatter.date(from: scheduled) else { return false }
        
        let calendar = Calendar.current
        let nowComponents = calendar.dateComponents([.hour, .minute], from: now)
        let scheduledComponents = calendar.dateComponents([.hour, .minute], from: scheduledDate)
        
        guard let nowHour = nowComponents.hour, let nowMin = nowComponents.minute,
              let schedHour = scheduledComponents.hour, let schedMin = scheduledComponents.minute else {
            return false
        }
        
        if nowHour > schedHour || (nowHour == schedHour && nowMin > schedMin) {
            return true
        }
        return false
    }
    
    private func formatDate(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        return formatter.string(from: date)
    }
}
