
import Foundation

class Operand {
    var number: Int
    var aBlock: (() -> ())?

    init(number: Int) {
        self.number = number
        print("Operand init")

        aBlock = {
            print(self.number)
        }
    }

    deinit {
        print("Operand deinit")
    }
}

// Перевірка retain cycle
var object: Operand? = Operand(number: 10)

object?.aBlock?()

object = nil

print("Object set to nil")

// Виправлення за допомогою weak
class OperandFixed {
    var number: Int
    var aBlock: (() -> ())?

    init(number: Int) {
        self.number = number
        print("OperandFixed init")

        aBlock = { [weak self] in
            print(self?.number ?? 0)
        }
    }

    deinit {
        print("OperandFixed deinit")
    }
}

// Перевірка виправлення
var objectFixed: OperandFixed? = OperandFixed(number: 20)

objectFixed?.aBlock?()

objectFixed = nil

print("ObjectFixed set to nil")
