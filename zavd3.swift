
import Foundation

// Створення словника nDict
let nDict: [String: String] = [
    "1": "One",
    "2": "Two",
    "3": "Three",
    "4": "Four",
    "5": "Five"
]
print("nDict:", nDict)

// Значення за ключем 3
print("Значення за ключем 3:", nDict["3"] ?? "Не знайдено")

// Значення за індексом ключа 4
if let index = nDict.index(forKey: "4") {
    print("Значення за індексом ключа 4:", nDict[index].value)
}

// Створення змінного словника
var mNDict = nDict
print("mNDict:", mNDict)

// Додавання елементів 6:Seven та 7:Six
mNDict["6"] = "Seven"
mNDict["7"] = "Six"
print("Додавання елементів:", mNDict)

// Оновлення значень без використання subscript
mNDict.updateValue("Six", forKey: "6")
mNDict.updateValue("Seven", forKey: "7")
mNDict.updateValue("Eight", forKey: "8")
print("Оновлення значень:", mNDict)

// Видалення елемента за ключем 5
let removedFive = mNDict.removeValue(forKey: "5")
print("Видалений елемент за ключем 5:", removedFive as Any)

// Видалення елемента за індексом ключа 4
if let index = mNDict.index(forKey: "4") {
    let removed = mNDict.remove(at: index)
    print("Видалений елемент:", removed)
}
print("Словник після видалення:", mNDict)

// Відстань між парами 1:One та 7:Seven
if let indexOne = mNDict.index(forKey: "1"),
   let indexSeven = mNDict.index(forKey: "7") {

    let distance = abs(mNDict.distance(
        from: indexOne,
        to: indexSeven
    ))

    print("Відстань між 1:One та 7:Seven:", distance)
}

// Масив ключів словника
let mNDictKeys = Array(mNDict.keys)
print("Ключі словника:", mNDictKeys)

// Масив значень словника
let mNDictValues = Array(mNDict.values)
print("Значення словника:", mNDictValues)

// Кількість елементів, ключів та значень
print("Кількість елементів:", mNDict.count)
print("Кількість ключів:", mNDictKeys.count)
print("Кількість значень:", mNDictValues.count)

// Рядкове представлення словника
print("Рядкове представлення:", mNDict.description)
