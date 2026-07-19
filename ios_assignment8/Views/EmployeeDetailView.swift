//
//  EmployeeDetailView.swift
//  ios_assignment8
//
//  Created by Jake on 2026-07-15.
//

import SwiftUI

struct EmployeeDetailView: View {
    let employee: Employee
    @State private var shifts: [Shift] = []
    @State private var isLoading = false
    
    private let shiftService = ShiftService()
    
    var body: some View {
        VStack {
            // Clock Buttons
            HStack(spacing: 16) {
                Button("Clock In") {
                    shiftService.clockIn(employee: employee)
                    loadShifts()
                }
                .buttonStyle(.borderedProminent)
                
                Button("Clock Out") {
                    if let activeShift = shifts.first(where: { $0.clockOut == nil }) {
                        shiftService.clockOut(employeeId: employee.id!, shiftId: activeShift.id ?? "")
                        loadShifts()
                    }
                }
                .buttonStyle(.bordered)
            }
            .padding()
            
            // Shifts List
            if isLoading {
                ProgressView("Loading shifts...")
                    .frame(maxHeight: .infinity)
            } else if shifts.isEmpty {
                Text("No shifts recorded yet")
                    .foregroundColor(.secondary)
                    .frame(maxHeight: .infinity)
            } else {
                List {
                    Section(header: Text("Shift History (\(shifts.count))").font(.headline)) {
                        ForEach(shifts) { shift in
                            ShiftRow(shift: shift)
                        }
                    }
                }
                .listStyle(.insetGrouped)
            }
        }
        .navigationTitle(employee.name ?? "Employee")
        .onAppear {
            loadShifts()
        }
    }
    
    private func loadShifts() {
        isLoading = true
        shiftService.fetchShifts(employeeId: employee.id!) { list in
            self.shifts = list.sorted { ($0.clockIn ?? Date.distantPast) > ($1.clockIn ?? Date.distantPast) }
            self.isLoading = false
        }
    }
}

// MARK: - Reusable Row
struct ShiftRow: View {
    let shift: Shift
    
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(shift.date)
                .font(.headline)
            
            HStack {
                if let inTime = shift.clockIn {
                    Text("In: \(inTime.formatted(date: .omitted, time: .shortened))")
                }
                Spacer()
                if let outTime = shift.clockOut {
                    Text("Out: \(outTime.formatted(date: .omitted, time: .shortened))")
                } else if shift.clockIn != nil {
                    Text("Clocked In")
                        .foregroundColor(.green)
                }
            }
            
            if shift.isLate == true {
                Text("● Late")
                    .foregroundColor(.red)
                    .font(.caption.bold())
            }
        }
        .padding(.vertical, 4)
    }
}
