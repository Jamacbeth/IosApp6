//
//  EmployeeShiftView.swift
//  ios_assignment8
//
//  Created by Jake on 2026-07-16.
//
import SwiftUI

struct EmployeeShiftView: View {
    let employee: Employee
    private let shiftService = ShiftService()
    @State private var shifts: [Shift] = []

    var body: some View {
        List(shifts) { shift in
            VStack(alignment: .leading) {
                Text(shift.date)
                    .font(.headline)

                Text("\(shift.start) to \(shift.end.isEmpty ? "—" : shift.end)")
                    .font(.subheadline)

                if let clockIn = shift.clockIn {
                    Text("Clock In: \(clockIn.formatted(date: .omitted, time: .shortened))")
                        .font(.caption)
                }

                if let clockOut = shift.clockOut {
                    Text("Clock Out: \(clockOut.formatted(date: .omitted, time: .shortened))")
                        .font(.caption)
                }

                if let isLate = shift.isLate {
                    Text(isLate ? "Late" : "On Time")
                        .font(.caption)
                        .foregroundColor(isLate ? .red : .green)
                }
            }
            .padding(.vertical, 4)
        }
        .navigationTitle("\(employee.name)'s Shifts")
        .onAppear {
            shiftService.fetchShifts(employeeId: employee.id!) { list in
                shifts = list
            }
        }
    }
}
