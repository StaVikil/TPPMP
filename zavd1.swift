
import Foundation

// Клас Rational для роботи з раціональними числами
class Rational: NSCopying, Comparable {
    private(set) var numerator: Int
    private(set) var denominator: Int

    init(_ numerator: Int, _ denominator: Int) {
        precondition(denominator != 0, "Denominator cannot be zero")

        self.numerator = numerator
        self.denominator = denominator

        let divisor = Rational.gcd(abs(numerator), abs(denominator))

        self.numerator /= divisor
        self.denominator /= divisor

        if self.denominator < 0 {
            self.numerator = -self.numerator
            self.denominator = -self.denominator
        }
    }

    // Знаходження найбільшого спільного дільника
    private static func gcd(_ a: Int, _ b: Int) -> Int {
        if b == 0 {
            return a
        }
        return gcd(b, a % b)
    }

    // Додавання як метод класу
    static func add(_ a: Rational, _ b: Rational) -> Rational {
        return Rational(
            a.numerator * b.denominator + b.numerator * a.denominator,
            a.denominator * b.denominator
        )
    }

    // Віднімання як метод класу
    static func subtract(_ a: Rational, _ b: Rational) -> Rational {
        return Rational(
            a.numerator * b.denominator - b.numerator * a.denominator,
            a.denominator * b.denominator
        )
    }

    // Множення
    func multiply(_ other: Rational) -> Rational {
        return Rational(
            numerator * other.numerator,
            denominator * other.denominator
        )
    }

    // Ділення
    func divide(_ other: Rational) -> Rational {
        precondition(other.numerator != 0, "Division by zero")

        return Rational(
            numerator * other.denominator,
            denominator * other.numerator
        )
    }

    // Копіювання об'єкта
    func copy(with zone: NSZone? = nil) -> Any {
        return Rational(numerator, denominator)
    }

    // Порівняння об'єктів
    static func == (a: Rational, b: Rational) -> Bool {
        return a.numerator == b.numerator &&
               a.denominator == b.denominator
    }

    static func < (a: Rational, b: Rational) -> Bool {
        return a.numerator * b.denominator <
               b.numerator * a.denominator
    }

    var description: String {
        return "\(numerator)/\(denominator)"
    }
}


// Клас Calculator з використанням Singleton
class Calculator {
    static let shared = Calculator()

    private init() {}

    // Додавання
    static func add(_ a: Rational, _ b: Rational) -> Rational {
        return Rational.add(a, b)
    }

    // Віднімання
    static func subtract(_ a: Rational, _ b: Rational) -> Rational {
        return Rational.subtract(a, b)
    }

    // Множення
    func multiply(_ a: Rational, _ b: Rational) -> Rational {
        return a.multiply(b)
    }

    // Ділення
    func divide(_ a: Rational, _ b: Rational) -> Rational {
        return a.divide(b)
    }

    // Обчислення виразу з урахуванням пріоритету операцій
    func calculate(numbers: [Rational], operators: [Character]) -> Rational {
        precondition(numbers.count == operators.count + 1)

        var values = numbers
        var ops = operators

        // Спочатку множення та ділення
        var i = 0

        while i < ops.count {
            if ops[i] == "*" || ops[i] == "/" {
                let result: Rational

                if ops[i] == "*" {
                    result = multiply(values[i], values[i + 1])
                } else {
                    result = divide(values[i], values[i + 1])
                }

                values[i] = result
                values.remove(at: i + 1)
                ops.remove(at: i)
            } else {
                i += 1
            }
        }

        // Потім додавання та віднімання
        var result = values[0]

        for i in 0..<ops.count {
            if ops[i] == "+" {
                result = Calculator.add(result, values[i + 1])
            } else if ops[i] == "-" {
                result = Calculator.subtract(result, values[i + 1])
            }
        }

        return result
    }
}


// Демонстрація роботи програми

let calculator = Calculator.shared

print("=== Rational Calculator ===")

let a = Rational(1, 2)
let b = Rational(3, 4)

// Основні арифметичні операції
print("Addition:", Calculator.add(a, b))
print("Subtraction:", Calculator.subtract(a, b))
print("Multiplication:", calculator.multiply(a, b))
print("Division:", calculator.divide(a, b))

// Порівняння
print("a == b:", a == b)
print("a < b:", a < b)
print("a > b:", a > b)

// Копіювання
let copied = a.copy() as! Rational

print("Original:", a)
print("Copied:", copied)

// Перевірка Singleton
print("Singleton:", calculator === Calculator.shared)

// Перевірка пріоритету операцій
let n1 = Rational(1, 2)
let n2 = Rational(1, 3)
let n3 = Rational(2, 3)
let n4 = Rational(1, 4)

let result = calculator.calculate(
    numbers: [n1, n2, n3, n4],
    operators: ["+", "*", "-"]
)

print("Expression: 1/2 + 1/3 * 2/3 - 1/4")
print("Result:", result)
