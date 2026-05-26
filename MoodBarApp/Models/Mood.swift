import Foundation

enum Mood: String, Codable, CaseIterable {
    case happy
    case sleepy
    case bored
    case annoyed
    case nervous
    case confused
    case dizzy

    var title: String {
        switch self {
        case .happy:
            return "Happy"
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
        case .dizzy:
            return "Dizzy"
        }
    }

    var imageName: String {
        switch self {
        case .happy:
            return "happy"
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
        case .dizzy:
            return "dizzy"
        }
    }
}
