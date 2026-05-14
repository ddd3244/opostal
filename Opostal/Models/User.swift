import SwiftUI

struct User: Identifiable, Hashable {
    let id: UUID
    var name: String
    var handle: String
    /// Two-letter monogram shown in the avatar when no photo is available.
    var monogram: String
    /// Stable seed so each contact gets its own consistent gradient.
    var avatarSeed: Int
    var status: PresenceStatus
}

enum PresenceStatus: Equatable, Hashable {
    case online
    case lastSeen(Date)
    case offline

    var label: String {
        switch self {
        case .online:                return "Online"
        case .lastSeen(let date):    return "Last seen \(Self.relative.localizedString(for: date, relativeTo: Date()))"
        case .offline:               return "Offline"
        }
    }

    private static let relative: RelativeDateTimeFormatter = {
        let f = RelativeDateTimeFormatter()
        f.unitsStyle = .short
        return f
    }()
}
