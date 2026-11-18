var email = "hmitens@gmail.com"

// 1. Vérifications de base
if email.isEmpty {
    print("Email address must not be empty")
} else if !email.contains("@") || !email.contains(".") {
    print("Email address must contain @ and .")
} else {
    // 2. Premier découpage par le "@"
    let components = email.split(separator: "@")
    
    if components.count == 2 {
        let username = String(components[0])
        let domainFull = String(components[1]) // ex: "gmail.com"
        
        // 3. Second découpage de la partie domaine par le "." pour l'extension
        let domainParts = domainFull.split(separator: ".")
        
        if domainParts.count == 2 {
            let domainName = String(domainParts[0]) // ex: "gmail"
            let domainExtension = String(domainParts[1]) // ex: "com"
            
            // Affichage final demandé
            print("Username: \(username)")
            print("Domain: \(domainFull)")
            print("Domain extension: \(domainExtension)")
        } else {
            print("Invalid domain format")
        }
        
    } else {
        print("Invalid email format")
    }
}