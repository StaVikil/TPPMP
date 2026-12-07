
import Foundation

func analyzeString(_ text: String) {
    var counts: [Character: Int] = [:]

    for character in text {
        if let count = counts[character] {
            counts[character] = count + 1
        } else {
            counts[character] = 1
        }
    }

    print("Рядок:", text)
    print("\nСимвол | Кількість")
    print("------------------")

    let sortedCharacters = counts.keys.sorted {
        String($0) < String($1)
    }

    for character in sortedCharacters {
        print("   \(character)   |    \(counts[character]!)")
    }
}

analyzeString("Hello World")
