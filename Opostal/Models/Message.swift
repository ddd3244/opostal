import Foundation

struct Message: Identifiable, Hashable {
    let id: UUID
    let authorID: UUID
    var body: String
    var sentAt: Date
    var delivery: Delivery

    enum Delivery: Hashable {
        case sending
        case sent
        case delivered
        case read
        case failed
    }
}
