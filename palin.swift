/* Exercise 6: Format a phone number
 
 This is especially relevant to registration forms and contact applications.
 
 Given:
 let phone = "0550123456 "
 
 Transform it into:
 "0550 12 34 56"

 - Remove spaces and punctuation.
 - Check the number of digits.
 - Format it consistently.
 - Handle invalid input.

 Concepts: filter, prefix, suffix, String.

*/

var phone = "0550123456 "

// Remove spaces and punctuation
let cleanedPhone = phone.filter { $0.isNumber }

// Check the number of digits
guard cleanedPhone.count == 10 else {
    print("Invalid phone number")
    exit(1)
}

// Format it consistently
let formattedPhone = "\(cleanedPhone.prefix(4)) \(cleanedPhone.dropFirst(4).prefix(2)) \(cleanedPhone.dropFirst(6).prefix(2)) \(cleanedPhone.dropFirst(8))"

print(formattedPhone) // Output: "0550 12 34 56"

