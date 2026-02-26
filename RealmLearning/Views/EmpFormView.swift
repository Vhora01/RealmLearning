//
//  EmpFormView.swift
//  RealmLearning
//
//  Created by Prakash on 25/02/26.
//

import SwiftUI

struct EmpFormView: View {
    
    @Binding var empName : String
    @Binding var department : String
    let isUpdate :Bool
    var okButtonClick:(()->Void)?
    var cancelButtonClick:(()->Void)?
    
    var body: some View {
        VStack(alignment:.center,spacing: 10){
            VStack(spacing:15){
                TextField("Enter Employee Name", text: $empName)
                    .textFieldStyle(.roundedBorder)
                TextField("Enter Department", text: $department)
                    .textFieldStyle(.roundedBorder)
            }
            .padding()
            
            HStack{
                Button( isUpdate ? "Update" : "OK") {
                    okButtonClick?()
                }
                .buttonStyle(.borderedProminent)
                Button("Cancel") {
                    cancelButtonClick?()
                }
                .buttonStyle(.borderedProminent)
            }
        }
        .padding()
        .background(Color.accentColor.opacity(0.2))
        .clipShape(.rect(cornerRadius: 20))
        .padding(.horizontal)
        .overlay {
            RoundedRectangle(cornerRadius: 20)
                .stroke(Color.black,lineWidth: 1.5)
                .padding(.horizontal)
        }
    }
}

#Preview {
    EmpFormView(empName: .constant(""), department: .constant(""), isUpdate: false,okButtonClick: nil,cancelButtonClick: nil)
}
