//
//  EmployeeListView.swift
//  ios_assignment8
//
//  Created by Jake on 2026-07-16.
//

import SwiftUI

struct EmployeeListView: View {
    @State private var employees: [Employee] = []
    @State private var showAddEmployee = false

    private let service = EmployeeService()

    var body: some View {
        NavigationView {
            List(employees) { employee in
                NavigationLink {
                    EmployeeDetailView(employee: employee)
                } label: {
                    Text(employee.name)
                }
            }
            .navigationTitle("Employees")
            .toolbar {
                Button("Add") {
                    showAddEmployee.toggle()
                }
            }
            .sheet(isPresented: $showAddEmployee) {
                AddEmployeeView()
            }
            .onAppear {
                service.fetchEmployees { list in
                    employees = list
                }
            }
        }
    }
}
