/*
Your input is this :
    let luckyNumbers = [7, 4, 38, 21, 16, 15, 12, 33, 31, 31, 49]
Your job is to:
    Filter out any numbers that are even 
    Sort the array in ascending order 
    Map them to strings in the format "7 is a lucky number"
    Print the resulting array, one item per line
*/

import Foundation

let luckyNumbers = [7, 4, 38, 21, 16, 15, 12, 33, 31, 49]

let filteredNumbers = luckyNumbers.filter {$0.isMultiple(of: 2)}
print(filteredNumbers)

let filteredNumbersSorted = filteredNumbers.sorted()

print(filteredNumbersSorted)


let luckyNumber = filteredNumbersSorted.map {"\($0) is a lucky number"}

for number in luckyNumber {
    print(number)
    
}