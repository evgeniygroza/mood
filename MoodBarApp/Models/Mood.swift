import Foundation

enum Mood: String, Codable, CaseIterable {
    case happy
    case proud
    case neutral
    case sleepy
    case bored
    case annoyed
    case nervous
    case confused

    var title: String {
        switch self {
        case .happy:
            return "Happy"
        case .proud:
            return "Proud"
        case .neutral:
            return "Neutral"
        case .sleepy:
            return "Sleepy"
        case .bored:
            return "Bored"
        case .annoyed:
            return "Annoyed"
        case .nervous:
            return "Nervous"
        case .confused:
            return "Confused"
        }
    }

    var imageName: String {
        switch self {
        case .happy:
            return "happy"
        case .proud:
            return "happy"
        case .neutral:
            return "bored"
        case .sleepy:
            return "sleepy"
        case .bored:
            return "bored"
        case .annoyed:
            return "annoyed"
        case .nervous:
            return "nervous"
        case .confused:
            return "confused"
        }
    }
}
