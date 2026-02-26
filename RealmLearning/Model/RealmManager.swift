//
//  RealmManager.swift
//  RealmLearning
//
//  Created by Prakash on 25/02/26.
//

import Foundation
import RealmSwift

protocol DBDelegate : AnyObject {
    associatedtype V
    func insert(value:V)
    func getValue()->[V]
    func delete(object: V)
    func update(selectedEmpObj:V,updateEmpObj:V)
}

class RealmManager:DBDelegate {

    typealias V = EmpModel
    private var defaultRealm : Realm

    init(){
        let username = "Employee"
        var configuration = Realm.Configuration.defaultConfiguration
        configuration.fileURL!.deleteLastPathComponent()
        configuration.fileURL!.appendPathComponent(username)
        configuration.fileURL!.appendPathExtension("realm")
        defaultRealm = try! Realm(configuration: configuration)
    }
    
    func insert(value: EmpModel) {
        do{
            try defaultRealm.write {
                defaultRealm.add(Employee(id: value.id, name: value.name, department: value.department))
            }
        }catch let err{
            print(err.localizedDescription)
        }
    }
    func getValue() -> [EmpModel]  {
        var arrEmp = [EmpModel]()
        let arrResult = defaultRealm.objects(Employee.self)
        for objResult in arrResult{
            arrEmp.append(EmpModel(id: objResult.id, name: objResult.name, department: objResult.department))
        }
        return arrEmp
    }
    
    func delete(object: EmpModel)  {
        let emp = defaultRealm.object(ofType: Employee.self, forPrimaryKey: object.id)!
        try! defaultRealm.write({
            defaultRealm.delete(emp)
        })
    }
    func update(selectedEmpObj: EmpModel, updateEmpObj: EmpModel) {
        let emp = defaultRealm.object(ofType: Employee.self, forPrimaryKey: selectedEmpObj.id)!
        try! defaultRealm.write({
            emp.name = updateEmpObj.name
            emp.department = updateEmpObj.department
        })
    }
}
