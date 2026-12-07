
import Foundation

func analyzeCharacter(_ character: Character) {
    print("\nСимвол:", character)

    let english = "abcdefghijklmnopqrstuvwxyz"
    let ukrainian = "абвгґдеєжзиіїйклмнопрстуфхцчшщьюя"

    let lower = String(character).lowercased()

    let isEnglish = english.contains(lower)
    let isUkrainian = ukrainian.contains(lower)

    if isEnglish || isUkrainian {
        print("Тип: літера")

        if isEnglish {
            print("Абетка: англійська")
        } else {
            print("Абетка: українська")
        }

        if String(character) == String(character).uppercased() {
            print("Регістр: великий")
        } else {
            print("Регістр: малий")
        }

    } else if character.isNumber {
        print("Тип: цифра")
    } else {
        print("Тип: інший символ")
    }
}

analyzeCharacter("А")
analyzeCharacter("b")
analyzeCharacter("7")
analyzeCharacter("!")
