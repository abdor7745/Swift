import Foundation

/* Write a function that accepts an integer from 1 through 10,000 and 
returns the integer square root of that number 
    You can't use the built-in sqrt() function or similar - you need to find 
        the square root yourself
    if the number is less than or greater than 10,000 you should throw an "out of bounds" error.

    You should only consider integer square roots
    if you can't find the square root, throw a "no root" error. */


import Foundation

enum RootError: Error {
    case outOfBounds
    case noRoot
}

func squareRoot(_ number: Int) throws -> Int {
    if number < 1 || number > 10_000 {
        throw RootError.outOfBounds
    }

    for candidate in 1...100 {
        if candidate * candidate == number {
            return candidate
        }
    }

    throw RootError.noRoot
}

let testNumbers = [81, 10, -5, 10_001, 10_000]

for number in testNumbers {
    do {
        let result = try squareRoot(number)
        print("\(number) -> square root: \(result)")
    } catch RootError.outOfBounds {
        print("\(number) -> Out of bounds")
    } catch RootError.noRoot {
        print("\(number) -> No root")
    } catch {
        print("\(number) -> Unexpected error: \(error)")
    }
}