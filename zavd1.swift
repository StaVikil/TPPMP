
import Foundation

// Декартові координати
struct CartesianPoint {
    private(set) var x: Double = 0
    private(set) var y: Double = 0

    init(x: Double = 0, y: Double = 0) {
        self.x = x
        self.y = y
    }
}

// Полярні координати
struct PolarPoint {
    private(set) var radius: Double = 0
    private(set) var angle: Double = 0

    init(radius: Double = 0, angle: Double = 0) {
        self.radius = radius
        self.angle = angle
    }
}

// Перелік систем координат
enum CoordinateSystem {
    case cartesian
    case polar
}

// Основна структура Point
struct Point {
    private(set) var cartesian: CartesianPoint
    private(set) var polar: PolarPoint

    // Створення точки за декартовими координатами
    init(x: Double = 0, y: Double = 0) {
        self.cartesian = CartesianPoint(x: x, y: y)

        let radius = sqrt(x * x + y * y)
        let angle = atan2(y, x)

        self.polar = PolarPoint(radius: radius, angle: angle)
    }

    // Створення точки за полярними координатами
    init(radius: Double, angle: Double) {
        let x = radius * cos(angle)
        let y = radius * sin(angle)

        self.cartesian = CartesianPoint(x: x, y: y)
        self.polar = PolarPoint(radius: radius, angle: angle)
    }

    // Переміщення за декартовими координатами
    mutating func move(x: Double, y: Double) {
        self = Point(x: x, y: y)
    }

    // Переміщення за полярними координатами
    mutating func move(radius: Double, angle: Double) {
        self = Point(radius: radius, angle: angle)
    }

    // Перетворення точки у рядок
    func toString(system: CoordinateSystem = .cartesian) -> String {
        switch system {
        case .cartesian:
            return "x: \(cartesian.x), y: \(cartesian.y)"

        case .polar:
            return "radius: \(polar.radius), angle: \(polar.angle)"
        }
    }
}

// Користувацький тип декартових координат
struct CartesianCoordinates {
    var x: Double
    var y: Double

    init(x: Double, y: Double) {
        self.x = x
        self.y = y
    }
}

// Користувацький тип полярних координат
struct PolarCoordinates {
    var radius: Double
    var angle: Double

    init(radius: Double, angle: Double) {
        self.radius = radius
        self.angle = angle
    }
}

// Розширення для обчислення відстані
extension Point {
    static func distance(_ first: Point, _ second: Point) -> Double {
        let dx = first.cartesian.x - second.cartesian.x
        let dy = first.cartesian.y - second.cartesian.y

        return sqrt(dx * dx + dy * dy)
    }
}

// Розширення з додатковими ініціалізаторами
extension Point {
    init(coordinates: CartesianCoordinates) {
        self.init(x: coordinates.x, y: coordinates.y)
    }

    init(coordinates: PolarCoordinates) {
        self.init(radius: coordinates.radius, angle: coordinates.angle)
    }
}

// Розширення з функціями створення точок
extension Point {
    static func create(x: Double, y: Double) -> Point {
        return Point(x: x, y: y)
    }

    static func create(radius: Double, angle: Double) -> Point {
        return Point(radius: radius, angle: angle)
    }

    static func create(coordinates: CartesianCoordinates) -> Point {
        return Point(coordinates: coordinates)
    }

    static func create(coordinates: PolarCoordinates) -> Point {
        return Point(coordinates: coordinates)
    }
}

// Демонстрація роботи
print("=== Task 1 ===")

var point1 = Point(x: 3, y: 4)
print("Cartesian:", point1.toString())
print("Polar:", point1.toString(system: .polar))

var point2 = Point(radius: 5, angle: 0.9273)
print("Point 2:", point2.toString())

// Переміщення точки
point1.move(x: 6, y: 8)
print("After moving:", point1.toString())

point1.move(radius: 10, angle: 1.0)
print("After polar moving:", point1.toString())

// Відстань між точками
print("Distance:", Point.distance(point1, point2))

// Користувацькі типи координат
let cartesian = CartesianCoordinates(x: 2, y: 3)
let polar = PolarCoordinates(radius: 5, angle: 1.2)

// Додаткові ініціалізатори
let point3 = Point(coordinates: cartesian)
let point4 = Point(coordinates: polar)

print("Point 3:", point3.toString())
print("Point 4:", point4.toString())

// Функції створення точок
let point5 = Point.create(x: 1, y: 2)
let point6 = Point.create(radius: 4, angle: 0.5)
let point7 = Point.create(coordinates: cartesian)
let point8 = Point.create(coordinates: polar)

print("Point 5:", point5.toString())
print("Point 6:", point6.toString())
print("Point 7:", point7.toString())
print("Point 8:", point8.toString())
