/* Make a protocol that descrobes a building
    Your protocol should require the following:
        A property storing how many rooms it has
        A property storing the cost as an integer
        A property storing the name of the estate agent selling the 
        A method for printing the sales summary of the building
    Create two structs, House and Office, that conform to it 
*/

import Foundation

protocol Building {
    var numberOfRooms: Int {get set}
    var cost: Int {get set}
    var name: String {get set}
    var sales: Double {get set}

    func salesSummary()
    
}
extension Building {
    
  func salesSummary() {
    print("""
    Sales summary for \(name):
    Number of rooms: \(numberOfRooms)
    Cost: \(cost) 
    Sales: \(sales) FCFA 
    """)
  }
    
}
struct House: Building {
    var numberOfRooms: Int
    var cost: Int
    var name: String
    var sales: Double
    
}

struct Office: Building {
    var numberOfRooms: Int
    var cost: Int
    var name: String
    var sales: Double
}

let house = House(numberOfRooms:5, cost: 500_000, name: "Prestige", sales: 25_000)
house.salesSummary()

let office = Office(numberOfRooms:56, cost: 9_000_000, name: "Presidence", sales: 68_000)
office.salesSummary()