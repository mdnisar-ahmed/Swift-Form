//
//  Person.swift
//  NewProjStruct
//
//  Created by Nisar Ahmed Mohammed on 11/8/25.
//
import Foundation

struct Person:Identifiable{
    let id = UUID()
    var name:String
    var age:Int
    init(_ name:String, _ age:Int){
        self.name=name
        self.age=age
    }
    func sayHello(){
        print("Hi, I'm \(name) and I'm \(age) years old.")
    }
    
}


enum PersonError:Error{
    case invalidAge
    case invalidName
}
