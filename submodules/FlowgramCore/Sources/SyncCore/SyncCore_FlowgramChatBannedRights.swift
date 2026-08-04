import Postbox
import FlatBuffers
import FlatSerialization

public struct FlowgramChatBannedRightsFlags: OptionSet, Hashable {
    public var rawValue: Int32
    
    public init(rawValue: Int32) {
        self.rawValue = rawValue
    }
    
    public init() {
        self.rawValue = 0
    }
    
    public static let banReadMessages = FlowgramChatBannedRightsFlags(rawValue: 1 << 0)
    public static let banSendMedia = FlowgramChatBannedRightsFlags(rawValue: 1 << 2)
    public static let banSendStickers = FlowgramChatBannedRightsFlags(rawValue: 1 << 3)
    public static let banSendGifs = FlowgramChatBannedRightsFlags(rawValue: 1 << 4)
    public static let banSendGames = FlowgramChatBannedRightsFlags(rawValue: 1 << 5)
    public static let banSendInline = FlowgramChatBannedRightsFlags(rawValue: 1 << 6)
    public static let banEmbedLinks = FlowgramChatBannedRightsFlags(rawValue: 1 << 7)
    public static let banSendPolls = FlowgramChatBannedRightsFlags(rawValue: 1 << 8)
    public static let banChangeInfo = FlowgramChatBannedRightsFlags(rawValue: 1 << 10)
    public static let banAddMembers = FlowgramChatBannedRightsFlags(rawValue: 1 << 15)
    public static let banPinMessages = FlowgramChatBannedRightsFlags(rawValue: 1 << 17)
    public static let banManageTopics = FlowgramChatBannedRightsFlags(rawValue: 1 << 18)
    public static let banSendPhotos = FlowgramChatBannedRightsFlags(rawValue: 1 << 19)
    public static let banSendVideos = FlowgramChatBannedRightsFlags(rawValue: 1 << 20)
    public static let banSendInstantVideos = FlowgramChatBannedRightsFlags(rawValue: 1 << 21)
    public static let banSendMusic = FlowgramChatBannedRightsFlags(rawValue: 1 << 22)
    public static let banSendVoice = FlowgramChatBannedRightsFlags(rawValue: 1 << 23)
    public static let banSendFiles = FlowgramChatBannedRightsFlags(rawValue: 1 << 24)
    public static let banSendText = FlowgramChatBannedRightsFlags(rawValue: 1 << 25)
    public static let banSendReactions = FlowgramChatBannedRightsFlags(rawValue: 1 << 27)
    public static let banEditRank = FlowgramChatBannedRightsFlags(rawValue: 1 << 26)
}

public struct FlowgramChatBannedRights: PostboxCoding, Equatable {
    public let flags: FlowgramChatBannedRightsFlags
    public let untilDate: Int32
    
    public init(flags: FlowgramChatBannedRightsFlags, untilDate: Int32) {
        self.flags = flags
        self.untilDate = untilDate
    }
    
    public init(decoder: PostboxDecoder) {
        self.flags = FlowgramChatBannedRightsFlags(rawValue: decoder.decodeInt32ForKey("f", orElse: 0))
        self.untilDate = decoder.decodeInt32ForKey("d", orElse: 0)
    }
    
    public func encode(_ encoder: PostboxEncoder) {
        encoder.encodeInt32(self.flags.rawValue, forKey: "f")
        encoder.encodeInt32(self.untilDate, forKey: "d")
    }
    
    public static func ==(lhs: FlowgramChatBannedRights, rhs: FlowgramChatBannedRights) -> Bool {
        return lhs.flags == rhs.flags && lhs.untilDate == rhs.untilDate
    }
    
    public init(flatBuffersObject: FlowgramCore_FlowgramChatBannedRights) throws {
        self.flags = FlowgramChatBannedRightsFlags(rawValue: flatBuffersObject.flags)
        self.untilDate = flatBuffersObject.untilDate
    }
    
    public func encodeToFlatBuffers(builder: inout FlatBufferBuilder) -> Offset {
        let start = FlowgramCore_FlowgramChatBannedRights.startFlowgramChatBannedRights(&builder)
        FlowgramCore_FlowgramChatBannedRights.add(flags: self.flags.rawValue, &builder)
        FlowgramCore_FlowgramChatBannedRights.add(untilDate: self.untilDate, &builder)
        return FlowgramCore_FlowgramChatBannedRights.endFlowgramChatBannedRights(&builder, start: start)
    }
}
