//
//  EmpCellView.swift
//  RealmLearning
//
//  Created by Prakash on 25/02/26.
//

import SwiftUI

struct EmpCellView: View {
    let name : String
    let department : String
    var body: some View {
        HStack {
            VStack(alignment:.leading){
                Text("Name")
                    .font(.system(size: 24) .weight(.bold))
                    .foregroundStyle(Color.secondary)
                Text(name)
                    .font(.subheadline)
            }
            Spacer()
            VStack(alignment:.leading){
                Text("Department")
                    .font(.system(size: 22) .weight(.bold))
                    .foregroundStyle(Color.secondary)
                Text(department)
                    .font(.subheadline)
            }
        }
    }
}

#Preview {
    EmpCellView(name: "Prakash", department: "Computer")
}
