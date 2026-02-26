//
//  EmpModel.swift
//  RealmLearning
//
//  Created by Prakash on 24/02/26.
//

import Foundation
import RealmSwift

class Employee : Object{
    @Persisted(primaryKey: true) var id :String
    @Persisted var name : String
    @Persisted var department : String
    convenience init(id: String, name: String, department: String) {
        self.init()
        self.id = id
        self.name = name
        self.department = department
    }
}


struct EmpModel{
    let id : String
    let name : String
    let department:String
}
