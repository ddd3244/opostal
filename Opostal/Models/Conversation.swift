import Foundation

struct Conversation: Identifiable, Hashable {
    let id: UUID
    var peer: User
    var messages: [Message]
    var unreadCount: Int
    var lastActivity: Date
    var pinned: Bool
    var muted: Bool
    var peerIsTyping: Bool

    var lastMessage: Message? { messages.last }
}

struct CallRecord: Identifiable, Hashable {
    let id: UUID
    var peer: User
    var direction: Direction
    var kind: Kind
    var startedAt: Date
    var duration: TimeInterval?

    enum Direction: Hashable { case incoming, outgoing, missed }
    enum Kind: Hashable { case voice, video }
}

struct Story: Identifiable, Hashable {
    let id: UUID
    var author: User
    var postedAt: Date
    /// Hex string used to render a tinted gradient placeholder when there is no media.
    var accent: String
    var seen: Bool
}
