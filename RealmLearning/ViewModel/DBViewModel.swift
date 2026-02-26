//
//  DBViewModel.swift
//  RealmLearning
//
//  Created by Prakash on 25/02/26.
//

import SwiftUI

class DBViewModel : ObservableObject{
    private let dBManager = DBManager(delegate: RealmManager())
    @Published var arrEmp : [EmpModel] = []

    init() {
        self.arrEmp = self.dBManager.getValue()
    }

    func addEmployee(emp:EmpModel){
        dBManager.insert(value: emp)
        self.arrEmp.append(emp)
    }
    
    func deleteEmployee(indexSet : IndexSet){
        indexSet.forEach { ind in
            self.dBManager.delete(object: self.arrEmp[ind])
            self.arrEmp.remove(at: ind)
        }
    }
    func update(selectedEmpObj: EmpModel, updateEmpObj: EmpModel){
        dBManager.update(selectedEmpObj: selectedEmpObj, updateEmpObj: updateEmpObj)
        self.arrEmp.removeAll()
        self.arrEmp = self.dBManager.getValue()
        
    }
}
