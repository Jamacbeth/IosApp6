//
//  AddEmployeeView.swift
//  ios_assignment8
//
//  Created by Jake on 2026-07-15.
//

import SwiftUI

struct AddEmployeeView: View {
    @Environment(\.dismiss) var dismiss

    @State private var name = ""
    @State private var scheduledStart = ""

    private let service = EmployeeService()

    var body: some View {
        VStack(spacing: 20) {
            TextField("Employee Name", text: $name)
                .textFieldStyle(.roundedBorder)

            TextField("Scheduled Start (HH:mm)", text: $scheduledStart)
                .textFieldStyle(.roundedBorder)

            Button("Add Employee") {
                service.addEmployee(name: name, scheduledStart: scheduledStart)
                dismiss()
            }
            .buttonStyle(.borderedProminent)
        }
        .padding()
    }
}
