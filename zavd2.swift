
import Foundation

enum SortAlgorithm {
    case bubble
    case selection
}

func sortArray(_ array: [Int], algorithm: SortAlgorithm = .bubble) -> [Int] {
    var result = array

    switch algorithm {
    case .bubble:
        if result.count > 1 {
            for i in 0..<result.count {
                for j in 0..<(result.count - i - 1) {
                    if result[j] > result[j + 1] {
                        let temp = result[j]
                        result[j] = result[j + 1]
                        result[j + 1] = temp
                    }
                }
            }
        }

    case .selection:
        if result.count > 1 {
            for i in 0..<result.count {
                var minIndex = i

                for j in (i + 1)..<result.count {
                    if result[j] < result[minIndex] {
                        minIndex = j
                    }
                }

                let temp = result[i]
                result[i] = result[minIndex]
                result[minIndex] = temp
            }
        }
    }

    return result
}

let array = [8, 3, 6, 1, 9, 2]

print("Початковий масив:", array)
print("Сортування бульбашкою:", sortArray(array))
print("Сортування вибором:", sortArray(array, algorithm: .selection))
