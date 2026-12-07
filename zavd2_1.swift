
import Foundation

class Person {
    var name: String
    var child: Son?

    init(name: String) {
        self.name = name
        print("Person \(name) init")
    }

    deinit {
        print("Person \(name) deinit")
    }
}

class Son {
    var name: String
    var parent: Person?

    init(name: String) {
        self.name = name
        print("Son \(name) init")
    }

    deinit {
        print("Son \(name) deinit")
    }
}

// Створення об'єкта Person
do {
    let person = Person(name: "John")
}

// Створення об'єктів з циклічними посиланнями
do {
    let person = Person(name: "Alex")
    let son = Son(name: "Tom")

    person.child = son
    son.parent = person
}

// Виправлення циклічного посилання
class PersonFixed {
    var name: String
    var child: SonFixed?

    init(name: String) {
        self.name = name
        print("PersonFixed \(name) init")
    }

    deinit {
        print("PersonFixed \(name) deinit")
    }
}

class SonFixed {
    var name: String
    weak var parent: PersonFixed?

    init(name: String) {
        self.name = name
        print("SonFixed \(name) init")
    }

    deinit {
        print("SonFixed \(name) deinit")
    }
}

do {
    let person = PersonFixed(name: "Mike")
    let son = SonFixed(name: "David")

    person.child = son
    son.parent = person
}
