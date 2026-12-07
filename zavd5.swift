
import Foundation

func addition(_ a: Double, _ b: Double) -> Double {
    return a + b
}

func subtraction(_ a: Double, _ b: Double) -> Double {
    return a - b
}

func multiplication(_ a: Double, _ b: Double) -> Double {
    return a * b
}

func remainder(_ a: Double, _ b: Double) -> Double {
    return a.truncatingRemainder(dividingBy: b)
}

func power(_ base: Double, _ exponent: Double) -> Double {
    precondition(exponent.rounded() == exponent)

    var result = 1.0
    let count = Int(exponent < 0 ? -exponent : exponent)

    if count > 0 {
        for _ in 1...count {
            result *= base
        }
    }

    if exponent < 0 {
        return 1.0 / result
    }

    return result
}

// Меню вибору операції
func selectOperation(_ choice: Int) -> ((Double, Double) -> Double)? {
    print("\nОберіть операцію:")
    print("1 - Додавання")
    print("2 - Віднімання")
    print("3 - Множення")
    print("4 - Остача від ділення")
    print("5 - Піднесення до степеня")

    switch choice {
    case 1:
        return addition
    case 2:
        return subtraction
    case 3:
        return multiplication
    case 4:
        return remainder
    case 5:
        return power
    default:
        return nil
    }
}

// Основний калькулятор
func calculator(
    _ a: Double,
    _ b: Double,
    operation: (Double, Double) -> Double
) -> Double {
    return operation(a, b)
}

// Вхідні дані
let a = 10.0
let b = 3.0

print("Числа:", a, "і", b)

for choice in 1...5 {
    if let operation = selectOperation(choice) {
        let result = calculator(a, b, operation: operation)
        print("Результат операції \(choice):", result)
    }
}
