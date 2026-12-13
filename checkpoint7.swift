/* Make a class hierarchy for animals 
   Start with Animal, Add a legs property for the number of legs animal has
   Make Dog a subclass of Animal, giving it a speak() method that prints a dog
   barking string, but each subclass should print something different.
   Make Corgi and Poodle subclasses of Dog
   Make Cat an Animal subclass. Add a speak() method, with each subclass
   printing something different, and an isTame Boolean, set with an initializer.
   Make Persian and Lion as subclasses of Cat */

import Foundation

class Animal {
    let numberOfLegs: Int

    init(numberOfLegs: Int) {
        self.numberOfLegs = numberOfLegs
    }
}

class Dog: Animal {
    init() {
        super.init(numberOfLegs: 4)
    }

    func speak() {
        print("Dog barks")
    }
}

class Corgi: Dog {
    override func speak() {
        print("Corgi (\(numberOfLegs) legs): Boof! Boof!")
    }
}

class Poodle: Dog {
    override func speak() {
        print("Poodle (\(numberOfLegs) legs): Yip! Yip!")
    }
}

class Cat: Animal {
    let isTame: Bool

    init(numberOfLegs: Int = 4, isTame: Bool) {
        self.isTame = isTame
        super.init(numberOfLegs: numberOfLegs)
    }

    func speak() {
        print("Cat meows")
    }
}

class Persian: Cat {
    init() {
        super.init(isTame: true)
    }

    override func speak() {
        print("Persian (\(numberOfLegs) legs, tame: \(isTame)): Purr")
    }
}

class Lion: Cat {
    init() {
        super.init(isTame: false)
    }

    override func speak() {
        print("Lion (\(numberOfLegs) legs, tame: \(isTame)): Roar")
    }
}