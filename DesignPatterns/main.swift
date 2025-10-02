//
//  main.swift
//  DesignPatterns
//
//  Created by Elias Ferreira on 23/01/25.
//

import Foundation

// MARK: - Singleton
func singletonExample() {
    let instance1 = Singleton.shared
    let instance2 = Singleton.shared

    instance1.doSomething()
    instance2.doSomething()

    if instance1 === instance2 {
        print("Same instance")
    }

    // Get Error:
    // let instance = Singleton()
}

// MARK: - Factory

func factoryExample(creator: Creator) {
    print(creator.someOperation())
}


// MARK: - Main

//singletonExample()
factoryExample(creator: ConcreteCreator1())
factoryExample(creator: ConcreteCreator2())
