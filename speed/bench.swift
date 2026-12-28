import Foundation
struct Car { var kind: Int; var x, y, speed, heading: Double }
func run() {
    let n = 1_000_000, steps = 20
    var seed = 12345
    func rnd() -> Double { seed = (seed * 1103515245 + 12345) % 2147483648; return Double(seed) / 2147483648 }
    var cars: [Car] = []
    for i in 0..<n { let x = rnd() * 1000, y = rnd() * 1000, speed = rnd() * 30, heading = rnd() * 2 - 1; cars.append(Car(kind: i % 4, x: x, y: y, speed: speed, heading: heading)) }
    var total = [0.0, 0.0, 0.0, 0.0]
    for _ in 0..<steps { for i in cars.indices {
        cars[i].x += cars[i].speed * cars[i].heading * 0.016; cars[i].y += cars[i].speed * (1 - cars[i].heading) * 0.016
        if cars[i].x > 1000 { cars[i].x -= 1000 } else if cars[i].x < 0 { cars[i].x += 1000 }
        if cars[i].y > 1000 { cars[i].y -= 1000 }
        total[cars[i].kind] += cars[i].x * cars[i].y
    } }
    print(total.map { String(format: "%.3f", $0) }.joined(separator: " "))
}
run()
