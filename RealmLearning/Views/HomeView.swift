//
//  ContentView.swift
//  RealmLearning
//
//  Created by Prakash on 23/02/26.
//

import SwiftUI

struct HomeView: View {
    
    @State private var isOpenModel : Bool = false
    @State private var isUpdate : Bool = false
    @State private var empName : String = ""
    @State private var department : String = ""
    @StateObject var vm = DBViewModel()
    @State private var selectedEmpObj : EmpModel? = nil
    
    var body: some View {
        NavigationStack{
            ZStack {
                List {
                    ForEach(vm.arrEmp,id: \.id) { obj in
                        EmpCellView(name: obj.name, department: obj.department)
                            .onTapGesture {
                                onCellClick(empObject: obj)
                            }
                    }
                    .onDelete(perform: delete(_:))
                }
                PlusButtonView(isOpenModel: $isOpenModel)
            }
            .overlay {
                if isOpenModel{
                    EmpFormView(empName: $empName, department: $department, isUpdate: self.isUpdate) {
                        !self.isUpdate ? self.btnOkClick() : self.btnUpdateClick()
                    } cancelButtonClick: {
                        self.btnCancelClick()
                    }
                }
            }
            .navigationTitle("Realm Learning")
        }
    }
    
    private func btnOkClick(){
        if empName.isEmpty{
            
        }else if department.isEmpty{
            
        }else{
            vm.addEmployee(emp: EmpModel(id: UUID().uuidString, name: empName, department: department))
            isOpenModel = false
            empName = ""
            department = ""
        }
    }
    private func btnCancelClick(){
        isOpenModel.toggle()
        empName = ""
        department = ""
        self.isUpdate = false
        self.selectedEmpObj = nil
    }
    private func btnUpdateClick(){
        if empName.isEmpty{
            
        }else if department.isEmpty{
            
        }else{
            guard let selectedEmpObj = selectedEmpObj else {return}
            vm.update(selectedEmpObj: selectedEmpObj, updateEmpObj: EmpModel(id: "", name: empName, department: department))
            isOpenModel = false
            empName = ""
            department = ""
            self.selectedEmpObj = nil
            self.isUpdate = false
        }
    }
    private func onCellClick(empObject:EmpModel){
        self.selectedEmpObj = empObject
        self.isUpdate = true
        print(empObject)
        isOpenModel = true
        empName = empObject.name
        department = empObject.department
    }
    private func delete(_ indexSet : IndexSet){
        vm.deleteEmployee(indexSet: indexSet)
    }
}

#Preview {
    HomeView()
}
