import Foundation
var text = "Hello World. This is Swift programming language"

// Довжина рядка
print("Довжина:", text.count)

// Заміна i на u
text = text.replacingOccurrences(of: "i", with: "u")
print("Заміна:", text)

// Видалення 4-го, 7-го та 10-го символів
var characters = Array(text)

for position in [10, 7, 4] {
    characters.remove(at: position - 1)
}

text = String(characters)
print("Видалення:", text)

// Додавання рядка
text += " (modified)"
print("Додавання:", text)

// Перевірка на пустий рядок
print("Рядок пустий:", text.isEmpty)

// Додавання крапки
text += "."
print("Крапка:", text)

// Перевірка початку рядка
print("Починається з Hello:", text.hasPrefix("Hello"))

// Перевірка закінчення рядка
print("Закінчується на world.:",
      text.lowercased().hasSuffix("world."))

// Вставлення "-" після 10-го символа
characters = Array(text)
characters.insert("-", at: 10)
text = String(characters)
print("Вставлення:", text)

// Заміна "Thus us" на "It is"
text = text.replacingOccurrences(of: "Thus us", with: "It is")
print("Заміна:", text)

// Виведення 10-го та 15-го символів
characters = Array(text)

print("10-й символ:", characters[9])
print("15-й символ:", characters[14])

// Підрядок від 10-го до 14-го символа
let substring = String(characters[9..<14])
print("Підрядок:", substring)