
import Foundation

func factorial(_ number: Int) -> Int {
    if number < 0 {
        print("Число повинно бути невід'ємним")
        return 0
    }

    var result = 1

    if number > 1 {
        for i in 2...number {
            result *= i
        }
    }

    return result
}

let number = 5

print("Число:", number)
print("Факторіал:", factorial(number))
