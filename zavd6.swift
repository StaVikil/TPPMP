
import Foundation

// Коло: [x, y, радіус]
// Точка: [x, y]

func findLargestCircle(
    circles: [[Double]],
    point: [Double]
) -> [Double]? {

    var largestCircle: [Double]? = nil

    for circle in circles {
        let dx = point[0] - circle[0]
        let dy = point[1] - circle[1]

        if dx * dx + dy * dy <= circle[2] * circle[2] {
            if largestCircle == nil ||
                circle[2] > largestCircle![2] {
                largestCircle = circle
            }
        }
    }

    return largestCircle
}

let circles: [[Double]] = [
    [0, 0, 5],
    [2, 2, 4],
    [1, 1, 8],
    [10, 10, 2]
]

let point: [Double] = [2, 2]

if let circle = findLargestCircle(circles: circles, point: point) {
    print("Точка:", point)
    print("Найбільше коло:", circle)
    print("Радіус:", circle[2])
} else {
    print("Точка не належить жодному колу")
}
