import Foundation

/// Believable, non-generic seed data. No "John Doe", no "99.99%", names taken
/// from the taste-skill anti-slop guidance: feel realistic, slightly mixed.
enum MockData {
    struct Seed {
        let me: User
        let conversations: [Conversation]
        let calls: [CallRecord]
        let stories: [Story]
    }

    static func seed() -> Seed {
        let me = User(id: UUID(),
                      name: "You",
                      handle: "@you",
                      monogram: "YO",
                      avatarSeed: 0,
                      status: .online)

        let kira = User(id: UUID(), name: "Kira Vasilenko",     handle: "@kira",      monogram: "KV", avatarSeed: 1, status: .online)
        let arno = User(id: UUID(), name: "Arno Beauvais",      handle: "@arno_b",    monogram: "AB", avatarSeed: 2, status: .lastSeen(Date().addingTimeInterval(-540)))
        let mei  = User(id: UUID(), name: "Mei Hatanaka",       handle: "@meihat",    monogram: "MH", avatarSeed: 3, status: .lastSeen(Date().addingTimeInterval(-3_400)))
        let dimi = User(id: UUID(), name: "Dimitra Konstantinou", handle: "@dimi.k",  monogram: "DK", avatarSeed: 4, status: .online)
        let ravi = User(id: UUID(), name: "Ravi Subramanian",   handle: "@ravi",      monogram: "RS", avatarSeed: 5, status: .offline)
        let nora = User(id: UUID(), name: "Nora El-Amrani",     handle: "@nora",      monogram: "NA", avatarSeed: 6, status: .lastSeen(Date().addingTimeInterval(-86_000)))

        let now = Date()

        let convs: [Conversation] = [
            .init(id: UUID(),
                  peer: kira,
                  messages: [
                    .init(id: UUID(), authorID: kira.id, body: "Hey, you free at 7? I think I cracked the layout.", sentAt: now.addingTimeInterval(-7_200), delivery: .read),
                    .init(id: UUID(), authorID: me.id,   body: "Send a screenshot, give me a sec.",                  sentAt: now.addingTimeInterval(-7_140), delivery: .read),
                    .init(id: UUID(), authorID: kira.id, body: "Sending now. The grid is finally breathing.",        sentAt: now.addingTimeInterval(-7_080), delivery: .read),
                    .init(id: UUID(), authorID: kira.id, body: "Want to try the gradient I mentioned?",              sentAt: now.addingTimeInterval(-300),    delivery: .delivered),
                  ],
                  unreadCount: 2,
                  lastActivity: now.addingTimeInterval(-300),
                  pinned: true,
                  muted: false,
                  peerIsTyping: false),

            .init(id: UUID(),
                  peer: arno,
                  messages: [
                    .init(id: UUID(), authorID: arno.id, body: "Tomorrow morning works. Bring the deck.",            sentAt: now.addingTimeInterval(-9_600),  delivery: .read),
                    .init(id: UUID(), authorID: me.id,   body: "On it.",                                              sentAt: now.addingTimeInterval(-9_500),  delivery: .read),
                  ],
                  unreadCount: 0,
                  lastActivity: now.addingTimeInterval(-9_500),
                  pinned: true,
                  muted: false,
                  peerIsTyping: false),

            .init(id: UUID(),
                  peer: mei,
                  messages: [
                    .init(id: UUID(), authorID: mei.id, body: "I left the keys at the front desk.",                   sentAt: now.addingTimeInterval(-21_000), delivery: .delivered),
                  ],
                  unreadCount: 1,
                  lastActivity: now.addingTimeInterval(-21_000),
                  pinned: false,
                  muted: false,
                  peerIsTyping: false),

            .init(id: UUID(),
                  peer: dimi,
                  messages: [
                    .init(id: UUID(), authorID: dimi.id, body: "What did you think of the bezel idea?",               sentAt: now.addingTimeInterval(-46_000), delivery: .read),
                    .init(id: UUID(), authorID: me.id,   body: "It works. The inner highlight sells it.",             sentAt: now.addingTimeInterval(-45_800), delivery: .read),
                  ],
                  unreadCount: 0,
                  lastActivity: now.addingTimeInterval(-45_800),
                  pinned: false,
                  muted: true,
                  peerIsTyping: false),

            .init(id: UUID(),
                  peer: ravi,
                  messages: [
                    .init(id: UUID(), authorID: ravi.id, body: "Voice memo (0:42)",                                   sentAt: now.addingTimeInterval(-130_000), delivery: .read),
                  ],
                  unreadCount: 0,
                  lastActivity: now.addingTimeInterval(-130_000),
                  pinned: false,
                  muted: false,
                  peerIsTyping: false),

            .init(id: UUID(),
                  peer: nora,
                  messages: [
                    .init(id: UUID(), authorID: nora.id, body: "Happy birthday! Hope it was a good one.",             sentAt: now.addingTimeInterval(-260_000), delivery: .read),
                    .init(id: UUID(), authorID: me.id,   body: "Thank you, it was quiet and perfect.",                sentAt: now.addingTimeInterval(-259_800), delivery: .read),
                  ],
                  unreadCount: 0,
                  lastActivity: now.addingTimeInterval(-259_800),
                  pinned: false,
                  muted: false,
                  peerIsTyping: false),
        ]

        let calls: [CallRecord] = [
            .init(id: UUID(), peer: kira, direction: .outgoing, kind: .video, startedAt: now.addingTimeInterval(-3_600),  duration: 1_842),
            .init(id: UUID(), peer: arno, direction: .incoming, kind: .voice, startedAt: now.addingTimeInterval(-26_000), duration: 412),
            .init(id: UUID(), peer: mei,  direction: .missed,   kind: .voice, startedAt: now.addingTimeInterval(-90_000), duration: nil),
            .init(id: UUID(), peer: dimi, direction: .outgoing, kind: .voice, startedAt: now.addingTimeInterval(-180_000), duration: 96),
        ]

        let stories: [Story] = [
            .init(id: UUID(), author: kira, postedAt: now.addingTimeInterval(-1_800),  accent: "#7BA37B", seen: false),
            .init(id: UUID(), author: arno, postedAt: now.addingTimeInterval(-7_200),  accent: "#C28B5C", seen: false),
            .init(id: UUID(), author: mei,  postedAt: now.addingTimeInterval(-14_400), accent: "#A38EBA", seen: true),
            .init(id: UUID(), author: dimi, postedAt: now.addingTimeInterval(-25_000), accent: "#5C8CC2", seen: false),
            .init(id: UUID(), author: ravi, postedAt: now.addingTimeInterval(-44_000), accent: "#B86F6F", seen: true),
            .init(id: UUID(), author: nora, postedAt: now.addingTimeInterval(-66_000), accent: "#7E8B7E", seen: true),
        ]

        return Seed(me: me, conversations: convs, calls: calls, stories: stories)
    }
}
