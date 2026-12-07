
import Foundation

// Структура точки
struct Point {
    private(set) var x: Double = 0
    private(set) var y: Double = 0

    init(x: Double = 0, y: Double = 0) {
        self.x = x
        self.y = y
    }
}

// Перелік типів фігур
enum FigureType {
    case unknown
    case point
    case line
    case triangle
    case quadrilateral
    case polygon
}

// Структура фігури
struct Figure {
    private(set) var points: [Point]

    // Визначення типу фігури
    var type: FigureType {
        switch points.count {
        case 0:
            return .unknown
        case 1:
            return .point
        case 2:
            return .line
        case 3:
            return .triangle
        case 4:
            return .quadrilateral
        default:
            return .polygon
        }
    }

    // Ініціалізація через масив точок
    init(points: [Point]) {
        self.points = points
    }

    // Ініціалізація через ряд точок
    init(_ points: Point...) {
        self.points = points
    }

    // Індексатор для отримання точки
    subscript(index: Int) -> Point? {
        if index >= 0 && index < points.count {
            return points[index]
        }

        return nil
    }
}

// Розширення для обчислення площі та периметра
extension Figure {

    // Обчислення площі фігури
    func calculateArea() -> Double {
        if points.count < 3 {
            return 0
        }

        var sum = 0.0

        for i in 0..<points.count {
            let next = (i + 1) % points.count

            sum += points[i].x * points[next].y
            sum -= points[next].x * points[i].y
        }

        return abs(sum) / 2
    }

    // Обчислення периметра фігури
    func calculatePerimeter() -> Double {
        if points.count < 2 {
            return 0
        }

        var perimeter = 0.0

        if points.count == 2 {
            let dx = points[1].x - points[0].x
            let dy = points[1].y - points[0].y

            return sqrt(dx * dx + dy * dy)
        }

        for i in 0..<points.count {
            let next = (i + 1) % points.count

            let dx = points[next].x - points[i].x
            let dy = points[next].y - points[i].y

            perimeter += sqrt(dx * dx + dy * dy)
        }

        return perimeter
    }

    // Властивість площі
    var area: Double {
        return calculateArea()
    }

    // Властивість периметра
    var perimeter: Double {
        return calculatePerimeter()
    }
}



// Створення трикутника
let triangle = Figure(
    Point(x: 0, y: 0),
    Point(x: 4, y: 0),
    Point(x: 0, y: 3)
)

print("Triangle:")
print("Type: triangle")
print("Area:", triangle.area)
print("Perimeter:", triangle.perimeter)

// Створення чотирикутника
let rectangle = Figure(points: [
    Point(x: 0, y: 0),
    Point(x: 4, y: 0),
    Point(x: 4, y: 3),
    Point(x: 0, y: 3)
])

print("\nRectangle:")
print("Area:", rectangle.area)
print("Perimeter:", rectangle.perimeter)

// Отримання точки за індексом
if let point = rectangle[0] {
    print("\nPoint at index 0:")
    print("X:", point.x)
    print("Y:", point.y)
}

// Перевірка типу фігури
switch rectangle.type {
case .unknown:
    print("Unknown figure")
case .point:
    print("Point")
case .line:
    print("Line")
case .triangle:
    print("Triangle")
case .quadrilateral:
    print("Quadrilateral")
case .polygon:
    print("Polygon")
}
