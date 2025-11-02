//
//  DatabaseHelper.swift
//  democore
//
//  Created by Tanweer Alam on 30/09/25.
//

import Foundation
import CoreData
import UIKit
class DatabaseHelper{
    
   static  var shareInstance = DatabaseHelper()
    let context = (UIApplication.shared.delegate as? AppDelegate)?.persistentContainer.viewContext
    func save(object: [String:String]){
        let student = NSEntityDescription.insertNewObject(forEntityName: "Student", into: context!) as! Student
        student.name = object["name"]
        student.address = object["address"]
        student.city = object["city"]
        student.mobile = object["mobile"]
        do{
            try  context?.save()
        }catch{
            print("data is not save")
        }
    }
}

