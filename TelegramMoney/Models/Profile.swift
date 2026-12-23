import Foundation

/// What the profile and the Settings header show. Sample values; fill from the backend later.
struct Profile {
    var name = "Chloe"
    var phone = "+888 8888 8888"
    var status = "online"
    var balance: Double = 248.50                 // in Grams
    var posts = [Post(photo: "Post1", views: "124")]
}

struct Post: Identifiable {
    var photo: String                            // asset name
    var views: String
    var id: String { photo }
}
