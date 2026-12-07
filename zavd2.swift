
import Foundation

// Множина символів a, b, c, d
let chSet: Set<Character> = ["a", "b", "c", "d"]
print("chSet:", chSet)

// Створення змінної множини
var mChSet = chSet
print("mChSet:", mChSet)

// Кількість елементів
print("Кількість елементів:", mChSet.count)

// Додавання символу e
mChSet.insert("e")
print("Додавання e:", mChSet)

// Відсортована версія множини
let srtChSet = mChSet.sorted()
print("Відсортована множина:", srtChSet)

// Видалення символу f
let removedF = mChSet.remove("f")
print("Видалений символ f:", removedF as Any)

// Видалення символу d за індексом
if let index = mChSet.firstIndex(of: "d") {
    mChSet.remove(at: index)
}
print("Множина після видалення d:", mChSet)

// Відстань між першим елементом та символом a
if let indexA = mChSet.firstIndex(of: "a") {
    let distance = mChSet.distance(
        from: mChSet.startIndex,
        to: indexA
    )
    print("Відстань до a:", distance)
}

// Вставлення символу a
mChSet.insert("a")
print("Множина після вставлення a:", mChSet)

// Створення множин aSet та bSet
let aSet: Set<AnyHashable> = ["One", "Two", "Three", 1, 2]
let bSet: Set<AnyHashable> = [1, 2, 3, "One", "Two"]

print("aSet:", aSet)
print("bSet:", bSet)

// Спільні елементи множин
let commonSet = aSet.intersection(bSet)
print("Спільні елементи:", commonSet)

// Унікальні елементи кожної множини
let uniqueASet = aSet.subtracting(bSet)
let uniqueBSet = bSet.subtracting(aSet)

print("Унікальні елементи aSet:", uniqueASet)
print("Унікальні елементи bSet:", uniqueBSet)

// Елементи, які не є спільними
let differentSet = aSet.symmetricDifference(bSet)
print("Неспрільні елементи:", differentSet)

// Об'єднання множин
let unionSet = aSet.union(bSet)
print("Об'єднання множин:", unionSet)

// Створення множин
let xSet: Set<Int> = Set(2...4)
let ySet: Set<Int> = Set(1...6)
let zSet: Set<Int> = [3, 4, 2]
let x1Set: Set<Int> = [5, 6, 7]

print("xSet:", xSet)
print("ySet:", ySet)
print("zSet:", zSet)
print("x1Set:", x1Set)

// Перевірка входження множин
print("xSet входить у ySet:", xSet.isSubset(of: ySet))
print("ySet входить у xSet:", ySet.isSubset(of: xSet))

// Перевірка, чи містить множина іншу множину
print("xSet містить ySet:", xSet.isSuperset(of: ySet))
print("ySet містить xSet:", ySet.isSuperset(of: xSet))

// Перевірка рівності множин
print("xSet дорівнює zSet:", xSet == zSet)

// Перевірка входження, але не рівності
print("xSet входить у zSet, але не дорівнює йому:",
      xSet.isStrictSubset(of: zSet))

// Перевірка включення, але не рівності
print("xSet містить zSet, але не дорівнює йому:",
      xSet.isStrictSuperset(of: zSet))
