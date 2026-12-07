import Foundation


// 12 — 5 біт
let number1: Int8 = 12


// -100 — 8 біт
let number2: Int8 = -100

// 0x80 = 128
let number3: UInt8 = 0x80

// intmin = -32768
let number4: Int16 = Int16.min

// intmax = 9223372036854775807
let number5: Int64 = Int64.max

// 10235.34 - 32 біт
let number6: Float = 10235.34

// Символ "а"
let symbol: Character = "а"

// Рядок "Hello World"
let text: String = "Hello World"

// Істина - булеве значення
let isTrue: Bool = true

// Число 12 і його рядкове представлення
let pair = (12, "twelve")

print("1. ", number1)
print("2. ", number2)
print("3. ", String(number3, radix: 16))
print("4. ", number4)
print("5. ", number5)
print("6. ", number6)
print("7. ", symbol)
print("8. ", text)
print("9. ", isTrue)
print("10. ", pair)