
import Foundation

// Optional для цілого числа
var integerNumber: Int?

// Optional для числа з плаваючою крапкою
var decimalNumber: Double?

// Присвоєння значення
integerNumber = 10

// Додавання числа до самого себе
integerNumber! += integerNumber!
print("Після додавання:", integerNumber!)

// Зміна знака на протилежний
integerNumber = -integerNumber!
print("Протилежний знак:", integerNumber!)

// Присвоєння значення decimalNumber
decimalNumber = Double(integerNumber!)
print("Decimal number:", decimalNumber!)

// Створення Optional-пари
var pairOfValues: (Int?, Double?)? =
    (integerNumber, decimalNumber)

// Перевірка цілочислового значення
if let pair = pairOfValues, let intValue = pair.0 {
    print("Цілочислове значення:", intValue)
}

// Перевірка числа з плаваючою крапкою
if let pair = pairOfValues, let doubleValue = pair.1 {
    print("Дійсне значення:", doubleValue)
}

// Optional Binding для decimalNumber
if let value = decimalNumber {
    print("Decimal number через Optional Binding:", value)
}
