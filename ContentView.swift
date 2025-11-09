//
//  ContentView.swift
//  NewProjStruct
//
//  Created by Nisar Ahmed Mohammed on 11/8/25.
//

import SwiftUI

struct ContentView: View {
    @State private var name:String=""
    @State private var ageText:String=""
    @State private var people:[Person]=[]
    @State private var errorMessage:String=""
    
    @State private var message:String = ""
    var body: some View {
        VStack(spacing:20){
            Text(message)
                .padding()
                .onAppear{
                    var person1=Person("Ahmed", 29)
                    var person2=person1
                    person2.name="Nisar"
                    
                    message="""
                \(person1.name): \(person1.age) 
                \(person2.name): \(person2.age) 
                """
                    
                    
                }
            
            TextField("Enter your name", text:$name)
                .textFieldStyle(.roundedBorder)
                .padding(.horizontal)
            TextField("Enter age", text: $ageText)
                .textFieldStyle(.roundedBorder)
                .padding(.horizontal)
            
            Button("Add Person"){
                addPerson()
            }
            .buttonStyle(.borderedProminent)
            .padding(.bottom)
            
            if !errorMessage.isEmpty{
                Text(errorMessage)
                    .foregroundColor(.red)
                    .padding(.horizontal)
            }
            
            ShowData(xyz:$people)
            
        }
        .padding()
    }
    func addPerson(){
        do{
            let newPerson=try createPerson(name:name,age:ageText)
            people.append(newPerson)
            
            name=""
            ageText=""
            errorMessage=""
        }catch let error as PersonError {
            switch error {
            case .invalidName:
                errorMessage="Name must contain only letters and spaces."
            case .invalidAge:
                errorMessage="Age must be 2 digit number (10-99)"
            }
        }catch {
            errorMessage="Unknown error"
        }
    }
}
func createPerson(name:String,age:String) throws -> Person{
    let nameRegex="^[A-Za-z ]+$"
    guard !name.isEmpty && NSPredicate(format:"SELF MATCHES %@",nameRegex).evaluate(with: name) else {
        throw PersonError.invalidName
    }
    guard let ageInt=Int(age),(10...99).contains(ageInt) else{
        throw PersonError.invalidAge
    }
    return Person(name,ageInt)
}


struct ShowData:View{
    @Binding var xyz:[Person]
    var body:some View{
        List(xyz){
            person in
            Text("\(person.name) - \(person.age)")
        }
    }
}


#Preview {
    ContentView()
}
