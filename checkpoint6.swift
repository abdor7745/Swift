/* Create a new struct to store a information about a car. Include:
    Its model 
    Number of seats
    Current gear
Add a methode to change gears up or down
Have a think about variables and access control
Don't allow invalid gears - 1...10 seems a fair maximum range

*/

import Foundation

import Foundation

struct Car {
    var model: String
    let numberOfSeats: Int
    private(set) var currentGear: Int

    private static let validGears = 1...10

    init(model: String = "Toyota", numberOfSeats: Int, gear: Int = 1) {
        self.model = model
        self.numberOfSeats = numberOfSeats
        self.currentGear = Self.validGears.contains(gear) ? gear : 1
    }

    mutating func changeGear(to newGear: Int) {
        guard Self.validGears.contains(newGear) else { return }
        currentGear = newGear
    }
}

var toyota = Car(numberOfSeats: 4, gear: 2)

print(toyota)

toyota.changeGear(to: 5)
print(toyota)

toyota.changeGear(to: 1)
print(toyota)


