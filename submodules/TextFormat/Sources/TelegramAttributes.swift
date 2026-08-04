import Foundation
import FlowgramCore

public final class FlowgramHashtag {
    public let peerName: String?
    public let hashtag: String
    
    public init(peerName: String?, hashtag: String) {
        self.peerName = peerName
        self.hashtag = hashtag
    }
}

public final class FlowgramPeerMention {
    public let peerId: EnginePeer.Id
    public let mention: String
    
    public init(peerId: EnginePeer.Id, mention: String) {
        self.peerId = peerId
        self.mention = mention
    }
}

public final class FlowgramTimecode {
    public let time: Double
    public let text: String
    
    public init(time: Double, text: String) {
        self.time = time
        self.text = text
    }
}

public struct FlowgramTextAttributes {
    public static let URL = "UrlAttributeT"
    public static let PeerMention = "FlowgramPeerMention"
    public static let PeerTextMention = "FlowgramPeerTextMention"
    public static let BotCommand = "FlowgramBotCommand"
    public static let Hashtag = "FlowgramHashtag"
    public static let BankCard = "FlowgramBankCard"
    public static let Timecode = "FlowgramTimecode"
    public static let BlockQuote = "FlowgramBlockQuote"
    public static let Pre = "FlowgramPre"
    public static let Spoiler = "FlowgramSpoiler"
    public static let Code = "FlowgramCode"
    public static let Button = "FlowgramButton"
    public static let Date = "FlowgramDate"
}
