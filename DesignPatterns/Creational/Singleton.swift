//
//  Singleton.swift
//  DesignPatterns
//
//  Created by Elias Ferreira on 23/01/25.
//

import Foundation

class Singleton {
    static var shared = Singleton()
    
    private init() {}
    
    func doSomething() {
        print("Doing something...")
    }
}
