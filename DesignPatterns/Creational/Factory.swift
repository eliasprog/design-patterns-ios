//
//  Factory.swift
//  DesignPatterns
//
//  Created by Elias Ferreira on 23/01/25.
//

import Foundation

// Procut
protocol Product {
    func operation() -> String
}

class ConcreteProduct1: Product {
    func operation() -> String {
        return "ConcreteProduct1"
    }
}

class ConcreteProduct2: Product {
    func operation() -> String {
        return "ConcreteProduct2"
    }
}

// Creator
protocol Creator {
    func factoryMethod() -> Product
    func someOperation() -> String
}

extension Creator {
    func someOperation() -> String {
        let product = factoryMethod()
        return "Some operation from creator: " + product.operation()
    }
}

class ConcreteCreator1: Creator {
    func factoryMethod() -> Product {
        return ConcreteProduct1()
    }
}

class ConcreteCreator2: Creator {
    func factoryMethod() -> Product {
        return ConcreteProduct2()
    }
}
