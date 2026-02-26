//
//  DBManager.swift
//  RealmLearning
//
//  Created by Prakash on 25/02/26.
//
import Foundation

class DBManager<T:DBDelegate> {
    private var delegate : T
    init(delegate:  T) {
        self.delegate = delegate
    }
    
    func insert(value:EmpModel){
        self.delegate.insert(value: value as! T.V)
    }
    func getValue() -> [T.V] {
        return self.delegate.getValue()
    }
    func delete(object:EmpModel){
        self.delegate.delete(object: object as! T.V)
    }
    func update(selectedEmpObj: EmpModel, updateEmpObj: EmpModel){
        self.delegate.update(selectedEmpObj: selectedEmpObj as! T.V , updateEmpObj: updateEmpObj as! T.V)
    }
}
