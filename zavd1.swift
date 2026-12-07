
import Foundation

// Масив перших 10 чисел Фібоначчі
let fibArray = [0, 1, 1, 2, 3, 5, 8, 13, 21, 34]
print("fibArray:", fibArray)

// Масив у зворотному порядку
let revArray = Array(fibArray.reversed())
print("revArray:", revArray)

// Масив простих чисел до 100
let snglArray = [
    2, 3, 5, 7, 11, 13, 17, 19, 23, 29,
    31, 37, 41, 43, 47, 53, 59, 61, 67,
    71, 73, 79, 83, 89, 97
]
print("snglArray:", snglArray)

// Кількість елементів
print("Кількість елементів:", snglArray.count)

// 10-й елемент
print("10-й елемент:", snglArray[9])

// Підмасив з 15-го по 20-й елемент
print("Підмасив:", Array(snglArray[14...19]))

// Масив з 10 елементів, рівних 10-му елементу snglArray
let rptArray = Array(repeating: snglArray[9], count: 10)
print("rptArray:", rptArray)

// Масив непарних чисел від 0 до 10
var oddArray: [Int] = Array(arrayLiteral: 1, 3, 5, 7, 9)
print("oddArray:", oddArray)

// Додавання числа 11
oddArray.append(11)
print("Додавання 11:", oddArray)

// Додавання підмасиву
oddArray.append(contentsOf: [15, 17, 19])
print("Додавання підмасиву:", oddArray)

// Вставлення числа 13
oddArray.insert(13, at: 6)
print("Вставлення 13:", oddArray)

// Видалення елементів з 5-го до 8-го (невключно)
oddArray.removeSubrange(4..<7)
print("Видалення елементів:", oddArray)

// Видалення останнього елемента
if let lastElement = oddArray.popLast() {
    print("Видалений останній елемент:", lastElement)
}
print("Масив після видалення:", oddArray)

// Заміна елементів від 2-го до останнього
oddArray.replaceSubrange(1..<oddArray.count, with: [2, 3, 4])
print("Заміна елементів:", oddArray)

// Видалення елемента, рівного 3
if let index = oddArray.firstIndex(of: 3) {
    oddArray.remove(at: index)
}
print("Видалення числа 3:", oddArray)

// Перевірка наявності числа 3
print("Чи міститься число 3:", oddArray.contains(3))

// Рядкове представлення масиву
print("Рядкове представлення:", oddArray.description)
